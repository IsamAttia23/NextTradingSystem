using System.Net;
using System.Text.Json;
using System.Text.RegularExpressions;
using Microsoft.AspNetCore.Builder;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Playwright;
using NEXT.Application.Abstractions.Identity;
using NEXT.Domain.Entities;
using NEXT.Infrastructure.Identity.Entities;
using NEXT.Infrastructure.Identity.Security.Cryptography;
using NEXT.Infrastructure.Persistence;
using NEXT.Infrastructure.Stores;
using Npgsql;
using Xunit;

namespace NEXT.Tests;

public sealed class UnifiedLoginTests
{
    private const string Password = "Shared-Owner!2026";

    [StoreBrowserTheory]
    [InlineData("ar", 390)]
    [InlineData("en", 1280)]
    public Task OnePublicLoginAutomaticallyRoutesToOwnStoreWithoutListingOtherStores(string culture, int width) => Run(async (app, root, stores) =>
    {
        var browser = await app.Services.GetRequiredService<NEXT.web.Services.InvoicePdfBrowser>().GetAsync(default);
        await using var context = await browser.NewContextAsync(new() { Locale = culture, ViewportSize = new() { Width = width, Height = 1000 } });
        var page = await context.NewPageAsync();
        var origin = root.BaseAddress!.ToString().TrimEnd('/');
        var urls = new List<string>();
        page.Request += (_, request) => urls.Add(request.Url);
        await page.GotoAsync(origin + "/Account/Login?culture=" + culture);
        await page.Locator("[name=UserName]").FillAsync("owner-beta");
        await page.Locator("[name=Password]").FillAsync("Wrong-Password!2026");
        var invalid = page.WaitForResponseAsync(r => r.Url.EndsWith("/Account/ResolveLogin"));
        await page.Locator("form.auth-form [type=submit]").ClickAsync();
        Assert.Equal(400, (await invalid).Status);
        await page.Locator("[data-unified-login-error]:visible").WaitForAsync();
        Assert.DoesNotContain(stores[0].Name, await page.Locator("body").InnerTextAsync());
        Assert.DoesNotContain(stores[1].Name, await page.Locator("body").InnerTextAsync());
        await page.Locator("[name=Password]").FillAsync(Password);
        await page.Locator("form.auth-form [type=submit]").ClickAsync();
        var prefix = "/s/" + stores[1].Slug;
        await page.WaitForURLAsync(origin + prefix + "/");
        Assert.Equal(stores[1].Name, await page.Locator(".store-context-banner strong").InnerTextAsync());
        await page.GotoAsync(origin + prefix + "/Customers");
        Assert.Contains("Beta private customer", await page.Locator("body").InnerTextAsync());
        Assert.DoesNotContain("Alpha private customer", await page.Locator("body").InnerTextAsync());
        await Shot(page, $"unified-login-store-{culture}-{width}.png");
        await page.GotoAsync(origin + "/s/" + stores[0].Slug + "/Customers");
        Assert.Contains("/s/" + stores[0].Slug + "/Account/Login", page.Url);
        Assert.DoesNotContain("Alpha private customer", await page.Locator("body").InnerTextAsync());
        Assert.DoesNotContain(urls, url => url.Contains(Password, StringComparison.Ordinal) || url.Contains("Password=", StringComparison.OrdinalIgnoreCase));
        // A staff account absent from the main catalog must also be found automatically, without a shop selector.
        await using (var scope = app.Services.GetRequiredService<StoreScopeFactory>().Create(stores[1]))
        {
            var db = scope.ServiceProvider.GetRequiredService<NEXTDbContext>();
            var users = scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>();
            var employee = new ApplicationUser { Id = Guid.NewGuid(), UserName = "موظف_خاص", FullName = "Private employee", Email = "employee@example.test",
                BranchId = await db.Branches.Select(b => b.Id).FirstAsync(), IsActive = true };
            Assert.True((await users.CreateAsync(employee, Password)).Succeeded);
            Assert.True((await users.AddToRoleAsync(employee, "Admin")).Succeeded);
        }
        await page.GotoAsync(origin + "/s/" + stores[0].Slug + "/Account/Login?culture=" + culture);
        await page.Locator("[name=UserName]").FillAsync("موظف_خاص  ");
        await page.Locator("[name=Password]").FillAsync(Password);
        await page.Locator("form.auth-form [type=submit]").ClickAsync();
        await page.WaitForURLAsync(origin + prefix + "/");
        await page.GotoAsync(origin + prefix + "/Customers");
        Assert.Contains("Beta private customer", await page.Locator("body").InnerTextAsync());
        Assert.DoesNotContain("Alpha private customer", await page.Locator("body").InnerTextAsync());
        await Shot(page, $"unified-login-automatic-{culture}-{width}.png");
    });

    [StoreBrowserTheory]
    [InlineData("ar", 390, false)]
    [InlineData("en", 1280, false)]
    [InlineData("ar", 390, true)]
    [InlineData("en", 1280, true)]
    public Task ExistingMainAdministratorSignsInThroughTheSamePublicForm(string culture, int width, bool fromShop) => Run(async (app, root, stores) =>
    {
        await using (var scope = app.Services.CreateAsyncScope())
        {
            var db = scope.ServiceProvider.GetRequiredService<NEXTDbContext>();
            var users = scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>();
            var legacy = new ApplicationUser { Id = Guid.NewGuid(), UserName = "legacy-admin", FullName = "Legacy main administrator", Email = "legacy@example.test",
                BranchId = await db.Branches.Select(b => b.Id).FirstAsync(), IsActive = true };
            Assert.True((await users.CreateAsync(legacy, "Legacy-admin!2026")).Succeeded);
            Assert.True((await users.AddToRoleAsync(legacy, "Admin")).Succeeded);
            Assert.False(await users.IsInRoleAsync(legacy, "systemAdmin"));
            db.Customers.Add(new Customer { Name = "Legacy main customer" });
            await db.SaveChangesAsync();
        }
        var browser = await app.Services.GetRequiredService<NEXT.web.Services.InvoicePdfBrowser>().GetAsync(default);
        await using var context = await browser.NewContextAsync(new() { Locale = culture, ViewportSize = new() { Width = width, Height = 1000 } });
        var page = await context.NewPageAsync();
        var origin = root.BaseAddress!.ToString().TrimEnd('/');
        var login = fromShop ? "/s/" + stores[0].Slug + "/Account/Login?ReturnUrl=" + Uri.EscapeDataString("/s/" + stores[0].Slug + "/Customers") + "&culture=" + culture : "/Account/Login?culture=" + culture;
        await page.GotoAsync(origin + login);
        await page.Locator("[name=UserName]").FillAsync("ui-admin");
        await page.Locator("[name=Password]").FillAsync("Test-only!2026");
        await page.Locator("form.auth-form [type=submit]").ClickAsync();
        await page.WaitForURLAsync(origin + "/");
        await page.GotoAsync(origin + "/Stores");
        Assert.DoesNotContain("/Account/Login", page.Url);
        Assert.Contains(stores[0].Name, await page.Locator("body").InnerTextAsync());
        Assert.Contains(stores[1].Name, await page.Locator("body").InnerTextAsync());
        await Shot(page, $"unified-login-main-admin-{culture}-{width}-{fromShop}.png");
        await context.ClearCookiesAsync();
        await page.GotoAsync(origin + login);
        await page.Locator("[name=UserName]").FillAsync("legacy-admin");
        await page.Locator("[name=Password]").FillAsync("Legacy-admin!2026");
        await page.Locator("form.auth-form [type=submit]").ClickAsync();
        await page.WaitForURLAsync(origin + "/");
        await page.GotoAsync(origin + "/Customers");
        var body = await page.Locator("body").InnerTextAsync();
        Assert.Contains("Legacy main customer", body);
        Assert.DoesNotContain("Alpha private customer", body);
        Assert.DoesNotContain("Beta private customer", body);
    });

    [PostgresFact]
    public Task UnifiedDiscoveryPreservesMfaActivationAndRateLimits() => Run(async (app, root, stores) =>
    {
        await using (var scope = app.Services.GetRequiredService<StoreScopeFactory>().Create(stores[0]))
        {
            var users = scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>();
            var owner = (await users.FindByNameAsync("owner-alpha"))!;
            Assert.True((await users.ResetAuthenticatorKeyAsync(owner)).Succeeded);
            Assert.True((await users.SetTwoFactorEnabledAsync(owner, true)).Succeeded);
        }
        using var client = WorkspaceUiTests.Client(app);
        var form = await client.GetStringAsync("/Account/Login");
        using (var noCsrf = await client.PostAsync("/Account/ResolveLogin", new FormUrlEncodedContent(new Dictionary<string,string>
            { ["UserName"] = "shared-owner", ["Password"] = Password }))) Assert.Equal(HttpStatusCode.BadRequest, noCsrf.StatusCode);
        using var resolved = await WorkspaceUiTests.Post(client, "/Account/ResolveLogin", WorkspaceUiTests.Token(form), ("UserName", "owner-alpha"), ("Password", Password));
        Assert.True(resolved.IsSuccessStatusCode, await resolved.Content.ReadAsStringAsync());
        Assert.False(resolved.Headers.TryGetValues("Set-Cookie", out var cookies) && cookies.Any(c => c.Contains("Identity.Application")));
        var targets = JsonDocument.Parse(await resolved.Content.ReadAsStringAsync()).RootElement.GetProperty("choices").EnumerateArray().ToArray();
        Assert.Single(targets);
        var target = targets.Single(t => t.GetProperty("key").GetString() == stores[0].Id.ToString("N"));
        var token = JsonDocument.Parse(await client.GetStringAsync(target.GetProperty("tokenUrl").GetString()!)).RootElement.GetProperty("token").GetString()!;
        using var mfa = await WorkspaceUiTests.Post(client, target.GetProperty("loginUrl").GetString()!, token, ("UserName", "owner-alpha"), ("Password", Password));
        Assert.Equal(HttpStatusCode.Redirect, mfa.StatusCode);
        Assert.Contains("/s/" + stores[0].Slug + "/Account/Verify", mfa.Headers.Location!.ToString());
        Assert.DoesNotContain(mfa.Headers.GetValues("Set-Cookie"), c => c.StartsWith(".AspNetCore.Identity.Application"));
        using (var privateData = await client.GetAsync("/s/" + stores[0].Slug + "/Customers"))
            Assert.Equal(HttpStatusCode.Redirect, privateData.StatusCode);

        // Independent stores may contain legacy accounts with identical credentials. Never list or choose between them.
        foreach (var store in stores)
        {
            await using var scope = app.Services.GetRequiredService<StoreScopeFactory>().Create(store);
            var users = scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>();
            var db = scope.ServiceProvider.GetRequiredService<NEXTDbContext>();
            var account = new ApplicationUser { Id = Guid.NewGuid(), UserName = "collision-owner", FullName = "Legacy collision", Email = "collision@example.test",
                BranchId = await db.Branches.Select(b => b.Id).FirstAsync(), IsActive = true };
            Assert.True((await users.CreateAsync(account, Password)).Succeeded);
        }
        using (var collision = WorkspaceUiTests.Client(app))
        {
            var collisionForm = await collision.GetStringAsync("/Account/Login");
            using var ambiguous = await WorkspaceUiTests.Post(collision, "/Account/ResolveLogin", WorkspaceUiTests.Token(collisionForm),
                ("UserName", "collision-owner"), ("Password", Password));
            Assert.Equal(HttpStatusCode.Conflict, ambiguous.StatusCode);
            var body = await ambiguous.Content.ReadAsStringAsync();
            Assert.DoesNotContain(stores[0].Name, body);
            Assert.DoesNotContain(stores[1].Name, body);
            Assert.DoesNotContain(stores[0].Slug, body);
            Assert.DoesNotContain(stores[1].Slug, body);
            Assert.False(ambiguous.Headers.TryGetValues("Set-Cookie", out var auth) && auth.Any(c => c.Contains("Identity.Application")));
        }

        string activationCode;
        Guid staffId;
        await using (var scope = app.Services.GetRequiredService<StoreScopeFactory>().Create(stores[1]))
        {
            var db = scope.ServiceProvider.GetRequiredService<NEXTDbContext>();
            var account = new UserAccount { Id = Guid.NewGuid(), UserName = "pending-staff", FullName = "Pending staff", Email = "pending@example.test",
                BranchId = await db.Branches.Select(b => b.Id).FirstAsync(), IsActive = true };
            Assert.True((await scope.ServiceProvider.GetRequiredService<IUserManagementService>().CreateWithActivationOtpAsync(account)).Succeeded);
            staffId = account.Id;
            var message = await db.SecurityEmailMessages.SingleAsync(m => m.UserId == staffId);
            var body = scope.ServiceProvider.GetRequiredService<SecuritySecrets>().Decrypt(message.EncryptedBody);
            activationCode = Regex.Match(body, "[0-9]{5}").Value;
        }
        using var staff = WorkspaceUiTests.Client(app);
        var staffForm = await staff.GetStringAsync("/Account/Login");
        var badCode = activationCode == "11111" ? "22222" : "11111";
        for (var i = 0; i < 2; i++)
        {
            using var rejectedCode = await WorkspaceUiTests.Post(staff, "/Account/ResolveLogin", WorkspaceUiTests.Token(staffForm),
                ("UserName", "pending-staff"), ("Password", badCode));
            Assert.Equal(HttpStatusCode.BadRequest, rejectedCode.StatusCode);
        }
        await using (var scope = app.Services.GetRequiredService<StoreScopeFactory>().Create(stores[1]))
        {
            var db = scope.ServiceProvider.GetRequiredService<NEXTDbContext>();
            Assert.Equal(2, (await db.OtpChallenges.SingleAsync(c => c.UserId == staffId)).FailedAttempts);
            Assert.Equal(2, (await db.Users.SingleAsync(u => u.Id == staffId)).AccessFailedCount);
        }
        using var activationLookup = await WorkspaceUiTests.Post(staff, "/Account/ResolveLogin", WorkspaceUiTests.Token(staffForm),
            ("UserName", "pending-staff"), ("Password", activationCode));
        Assert.True(activationLookup.IsSuccessStatusCode, await activationLookup.Content.ReadAsStringAsync());
        var activationTarget = JsonDocument.Parse(await activationLookup.Content.ReadAsStringAsync()).RootElement.GetProperty("choices")[0];
        await using (var scope = app.Services.GetRequiredService<StoreScopeFactory>().Create(stores[1]))
            Assert.Null((await scope.ServiceProvider.GetRequiredService<NEXTDbContext>().OtpChallenges.SingleAsync(c => c.UserId == staffId)).UsedAt);
        token = JsonDocument.Parse(await staff.GetStringAsync(activationTarget.GetProperty("tokenUrl").GetString()!)).RootElement.GetProperty("token").GetString()!;
        using var activated = await WorkspaceUiTests.Post(staff, activationTarget.GetProperty("loginUrl").GetString()!, token,
            ("UserName", "pending-staff"), ("Password", activationCode));
        Assert.Equal(HttpStatusCode.Redirect, activated.StatusCode);
        Assert.Contains("/s/" + stores[1].Slug + "/Account/SetPassword", activated.Headers.Location!.ToString());
        using var replay = await WorkspaceUiTests.Post(staff, "/Account/ResolveLogin", WorkspaceUiTests.Token(staffForm),
            ("UserName", "pending-staff"), ("Password", activationCode));
        Assert.Equal(HttpStatusCode.BadRequest, replay.StatusCode);

        Guid lockedId;
        await using (var scope = app.Services.GetRequiredService<StoreScopeFactory>().Create(stores[1]))
        {
            var db = scope.ServiceProvider.GetRequiredService<NEXTDbContext>();
            var users = scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>();
            var user = new ApplicationUser { Id = Guid.NewGuid(), UserName = "lock-staff", FullName = "Lockout staff", Email = "lock@example.test",
                BranchId = await db.Branches.Select(b => b.Id).FirstAsync(), IsActive = true };
            Assert.True((await users.CreateAsync(user, Password)).Succeeded);
            lockedId = user.Id;
        }
        for (var i = 0; i < 3; i++)
        {
            using var attacker = WorkspaceUiTests.Client(app);
            var attackerForm = await attacker.GetStringAsync("/Account/Login");
            using var bad = await WorkspaceUiTests.Post(attacker, "/Account/ResolveLogin", WorkspaceUiTests.Token(attackerForm),
                ("UserName", "lock-staff"), ("Password", "Invalid-Password!2026"));
            Assert.Equal(HttpStatusCode.BadRequest, bad.StatusCode);
        }
        await using (var scope = app.Services.GetRequiredService<StoreScopeFactory>().Create(stores[1]))
        {
            var user = await scope.ServiceProvider.GetRequiredService<NEXTDbContext>().Users.SingleAsync(u => u.Id == lockedId);
            Assert.True(user.RequiresAdministratorUnlock);
            Assert.Equal(3, user.AccessFailedCount);
        }
        using (var blocked = WorkspaceUiTests.Client(app))
        {
            var blockedForm = await blocked.GetStringAsync("/Account/Login");
            using var correctButLocked = await WorkspaceUiTests.Post(blocked, "/Account/ResolveLogin", WorkspaceUiTests.Token(blockedForm),
                ("UserName", "lock-staff"), ("Password", Password));
            Assert.Equal(HttpStatusCode.BadRequest, correctButLocked.StatusCode);
        }

        using var guessing = WorkspaceUiTests.Client(app);
        var guessingForm = await guessing.GetStringAsync("/Account/Login");
        for (var i = 0; i < 5; i++)
        {
            using var rejected = await WorkspaceUiTests.Post(guessing, "/Account/ResolveLogin", WorkspaceUiTests.Token(guessingForm),
                ("UserName", "not-a-real-user"), ("Password", "Incorrect-Password!2026"));
            Assert.Equal(HttpStatusCode.BadRequest, rejected.StatusCode);
        }
        using var throttled = await WorkspaceUiTests.Post(guessing, "/Account/ResolveLogin", WorkspaceUiTests.Token(guessingForm),
            ("UserName", "not-a-real-user"), ("Password", "Incorrect-Password!2026"));
        Assert.Equal(HttpStatusCode.Conflict, throttled.StatusCode);
    });

    private static async Task Run(Func<WebApplication,HttpClient,IReadOnlyList<StoreRegistration>,Task> test)
    {
        await using var fixture = await PostgresInventoryTests.Database.Create(migrate: true);
        var ids = new[] { Guid.NewGuid(), Guid.NewGuid() };
        var app = await WorkspaceUiTests.StartAsync(postgresConnection: fixture.TestConnection, configureConfiguration: c =>
        { c["Stores:Enabled"] = "true"; c["Email:Smtp:Host"] = ""; c["Email:Resend:ApiKey"] = ""; c["Email:Gmail:ClientId"] = ""; });
        try
        {
            using var root = WorkspaceUiTests.Client(app);
            await WorkspaceUiTests.Login(root, "ui-admin");
            var stores = new List<StoreRegistration>();
            var sharedCustomer = Guid.NewGuid();
            for (var i = 0; i < ids.Length; i++)
            {
                var form = await root.GetStringAsync("/Stores/Create");
                using var response = await WorkspaceUiTests.Post(root, "/Stores/Create", WorkspaceUiTests.Token(form),
                    ("OperationId", ids[i].ToString()), ("Name", i == 0 ? "Alpha private shop" : "Beta private shop"),
                    ("OwnerName", "Store owner"), ("OwnerUserName", i == 0 ? "owner-alpha" : "owner-beta"), ("OwnerEmail", "owner@example.test"), ("OwnerPassword", Password));
                Assert.True(response.IsSuccessStatusCode, await response.Content.ReadAsStringAsync());
                await using var scope = app.Services.CreateAsyncScope();
                var store = (await scope.ServiceProvider.GetRequiredService<StoreCatalog>().FindAsync(ids[i], default))!;
                stores.Add(store);
                await using var shop = app.Services.GetRequiredService<StoreScopeFactory>().Create(store);
                var db = shop.ServiceProvider.GetRequiredService<NEXTDbContext>();
                db.Customers.Add(new Customer { Id = sharedCustomer, Name = i == 0 ? "Alpha private customer" : "Beta private customer" });
                await db.SaveChangesAsync();
            }
            await test(app, root, stores);
        }
        finally
        {
            await app.DisposeAsync();
            var options = new NpgsqlConnectionStringBuilder(fixture.TestConnection) { Database = "postgres", Pooling = false };
            await using var admin = new NpgsqlConnection(options.ConnectionString);
            await admin.OpenAsync();
            foreach (var id in ids)
            {
                var name = StoreServerSettings.DatabaseName(id);
                Assert.Equal("nts_trial_" + id.ToString("N"), name);
                await new NpgsqlCommand("DROP DATABASE IF EXISTS " + new NpgsqlCommandBuilder().QuoteIdentifier(name) + " WITH (FORCE)", admin).ExecuteNonQueryAsync();
            }
        }
    }
    private static async Task Shot(IPage page, string name)
    {
        var folder = Environment.GetEnvironmentVariable("NEXT_PDF_QA_DIRECTORY");
        if (string.IsNullOrWhiteSpace(folder)) return;
        Directory.CreateDirectory(folder);
        await page.ScreenshotAsync(new() { Path = Path.Combine(folder,name), FullPage = true });
    }
}
