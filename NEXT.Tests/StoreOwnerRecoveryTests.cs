using System.Net;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using NEXT.Application.DTOs.Stores;
using NEXT.Application.Security;
using NEXT.Domain.Entities;
using NEXT.Infrastructure.Identity;
using NEXT.Infrastructure.Identity.Entities;
using NEXT.Infrastructure.Persistence;
using NEXT.Infrastructure.Stores;
using Npgsql;
using Xunit;

namespace NEXT.Tests;

public sealed class StoreOwnerRecoveryTests
{
    [PostgresFact]
    public async Task SystemAdministratorCanRecoverMissingAndLockedOwnersWithoutLosingStoreData()
    {
        await using var fixture = await PostgresInventoryTests.Database.Create(migrate: true);
        var operation = Guid.NewGuid();
        var app = await WorkspaceUiTests.StartAsync(postgresConnection: fixture.TestConnection, configureConfiguration: c =>
        {
            c["Stores:Enabled"] = "true";
            c["Security:AdministratorRoles:0"] = SystemRoles.SystemAdmin;
            c["Email:Smtp:Host"] = ""; c["Email:Resend:ApiKey"] = ""; c["Email:Gmail:ClientId"] = "";
        });
        try
        {
            using var root = WorkspaceUiTests.Client(app);
            await WorkspaceUiTests.Login(root, "ui-admin");
            var form = await root.GetStringAsync("/Stores/Create");
            using (var weak = await Create("onlylowercasepassword")) Assert.Equal(HttpStatusCode.BadRequest, weak.StatusCode);
            await using (var scope = app.Services.CreateAsyncScope())
                Assert.Empty(await scope.ServiceProvider.GetRequiredService<StoreCatalog>().ListAsync(default));
            using (var create = await Create("Original-Owner!2026")) Assert.True(create.IsSuccessStatusCode, await create.Content.ReadAsStringAsync());
            StoreRegistration registration;
            await using (var scope = app.Services.CreateAsyncScope())
            {
                registration = (await scope.ServiceProvider.GetRequiredService<StoreCatalog>().FindAsync(operation, default))!;
                Assert.Equal(StoreState.Active, registration.State);
                var users = scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>();
                var reader = (await users.FindByNameAsync("ui-reader"))!;
                Assert.True((await users.AddToRoleAsync(reader, SystemRoles.StoreAdmin)).Succeeded);
                Assert.Null(await users.FindByNameAsync("تاجر_التجربة"));
            }
            using var ordinaryAdmin = WorkspaceUiTests.Client(app);
            await WorkspaceUiTests.Login(ordinaryAdmin, "ui-reader");
            using (var denied = await ordinaryAdmin.GetAsync("/Stores"))
            {
                Assert.Equal(HttpStatusCode.Redirect, denied.StatusCode);
                Assert.Contains("/Account/Denied", denied.Headers.Location!.ToString());
            }
            var prefix = "/s/" + registration.Slug;
            await using (var shop = app.Services.GetRequiredService<StoreScopeFactory>().Create(registration))
            {
                var users = shop.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>();
                var owner = (await users.FindByNameAsync("تاجر_التجربة"))!;
                Assert.True(await users.IsInRoleAsync(owner, SystemRoles.StoreAdmin));
                Assert.False(await users.IsInRoleAsync(owner, SystemRoles.SystemAdmin));
                await shop.ServiceProvider.GetRequiredService<SystemAdministratorInitializer>().InitializeAsync();
                Assert.False(await shop.ServiceProvider.GetRequiredService<RoleManager<Role>>().RoleExistsAsync(SystemRoles.SystemAdmin));
                var db = shop.ServiceProvider.GetRequiredService<NEXTDbContext>();
                db.Customers.Add(new Customer { Name = "Keep this merchant customer" });
                await db.SaveChangesAsync();
                // Simulate a legacy, active registration whose owner account was never created.
                await db.Database.ExecuteSqlRawAsync("DELETE FROM security.\"UserRoles\"; DELETE FROM security.\"Users\";");
            }
            var setup = await root.GetStringAsync("/Stores/SetupOwner/" + operation);
            using (var forbidden = await WorkspaceUiTests.Post(ordinaryAdmin, "/Stores/SetupOwner", WorkspaceUiTests.Token(await ordinaryAdmin.GetStringAsync("/Users")),
                ("Id", operation.ToString()), ("Version", registration.Version.ToString()), ("Password", "Unauthorized-Owner!2026")))
                Assert.Equal(HttpStatusCode.Redirect, forbidden.StatusCode);
            using (var repaired = await WorkspaceUiTests.Post(root, "/Stores/SetupOwner", WorkspaceUiTests.Token(setup),
                ("Id", operation.ToString()), ("Version", registration.Version.ToString()), ("Password", "Recovered-Owner!2026")))
                Assert.True(repaired.IsSuccessStatusCode, await repaired.Content.ReadAsStringAsync());
            using var ownerClient = WorkspaceUiTests.Client(app);
            var login = await ownerClient.GetStringAsync(prefix + "/Account/Login");
            using (var signedIn = await WorkspaceUiTests.Post(ownerClient, prefix + "/Account/Login", WorkspaceUiTests.Token(login),
                ("UserName", "تاجر_التجربة"), ("Password", "Recovered-Owner!2026")))
                Assert.Equal(HttpStatusCode.Redirect, signedIn.StatusCode);
            Assert.Contains("Keep this merchant customer", WebUtility.HtmlDecode(await ownerClient.GetStringAsync(prefix + "/Customers")));
            await using (var shop = app.Services.GetRequiredService<StoreScopeFactory>().Create(registration))
            {
                var users = shop.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>();
                var owner = (await users.FindByNameAsync("تاجر_التجربة"))!;
                owner.IsActive = false; owner.RequiresAdministratorUnlock = true; owner.MustChangePassword = true;
                owner.LockoutEnd = DateTimeOffset.UtcNow.AddHours(1);
                Assert.True((await users.UpdateAsync(owner)).Succeeded);
            }
            using (var reset = await WorkspaceUiTests.Post(root, "/Stores/SetupOwner", WorkspaceUiTests.Token(setup),
                ("Id", operation.ToString()), ("Version", registration.Version.ToString()), ("Password", "Restored-Owner!2026")))
                Assert.True(reset.IsSuccessStatusCode, await reset.Content.ReadAsStringAsync());
            using var newOwnerClient = WorkspaceUiTests.Client(app);
            login = await newOwnerClient.GetStringAsync(prefix + "/Account/Login");
            using (var signedIn = await WorkspaceUiTests.Post(newOwnerClient, prefix + "/Account/Login", WorkspaceUiTests.Token(login),
                ("UserName", "تاجر_التجربة"), ("Password", "Restored-Owner!2026")))
                Assert.Equal(HttpStatusCode.Redirect, signedIn.StatusCode);
            Assert.Contains("Keep this merchant customer", WebUtility.HtmlDecode(await newOwnerClient.GetStringAsync(prefix + "/Customers")));
            using (var stale = await WorkspaceUiTests.Post(root, "/Stores/SetupOwner", WorkspaceUiTests.Token(setup),
                ("Id", operation.ToString()), ("Version", "0"), ("Password", "Another-Owner!2026")))
                Assert.Equal(HttpStatusCode.Conflict, stale.StatusCode);

            await using (var scope = app.Services.CreateAsyncScope())
            {
                var catalog = scope.ServiceProvider.GetRequiredService<StoreCatalog>();
                var rootAdmin = (await scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>().FindByNameAsync("ui-admin"))!;
                for (var i = 0; i < 12; i++)
                {
                    var id = Guid.NewGuid();
                    await catalog.InsertAsync(new(id, "Queue store " + i.ToString("D2"), "queue-" + id.ToString("N"), StoreServerSettings.DatabaseName(id),
                        StoreState.Provisioning, "Queued owner", "queued-" + i.ToString("D2"), "queue-" + i + "@example.test", new string('A', 64), rootAdmin.Id, DateTimeOffset.UtcNow, 1), default);
                }
            }
            var secondPage = await root.GetStringAsync("/Stores?SearchTerm=Queue+store&State=Provisioning&PageNumber=2&PageSize=10&SortBy=Name");
            Assert.Contains("queued-10", secondPage);
            Assert.Contains("queued-11", secondPage);
            Assert.DoesNotContain("queued-00", secondPage);
            Assert.Contains("store-list-table", secondPage);

            Task<HttpResponseMessage> Create(string password) => WorkspaceUiTests.Post(root, "/Stores/Create", WorkspaceUiTests.Token(form),
                ("OperationId", operation.ToString()), ("Name", "Recovery shop"), ("OwnerName", "Shop owner"),
                ("OwnerUserName", "تاجر_التجربة"), ("OwnerEmail", "owner@example.test"), ("OwnerPassword", password));
        }
        finally
        {
            await app.DisposeAsync();
            var connection = new NpgsqlConnectionStringBuilder(fixture.TestConnection) { Database = "postgres", Pooling = false };
            await using var admin = new NpgsqlConnection(connection.ConnectionString);
            await admin.OpenAsync();
            var name = StoreServerSettings.DatabaseName(operation);
            Assert.Equal("nts_trial_" + operation.ToString("N"), name);
            await new NpgsqlCommand("DROP DATABASE IF EXISTS " + new NpgsqlCommandBuilder().QuoteIdentifier(name) + " WITH (FORCE)", admin).ExecuteNonQueryAsync();
        }
    }
}
