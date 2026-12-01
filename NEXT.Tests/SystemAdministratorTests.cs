using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using NEXT.Application.Abstractions.Context;
using NEXT.Application.Abstractions.Identity;
using NEXT.Application.Exceptions;
using NEXT.Application.Security;
using NEXT.Infrastructure.Identity;
using NEXT.Infrastructure.Identity.Entities;
using NEXT.Infrastructure.Persistence;
using Xunit;

namespace NEXT.Tests;

public sealed class SystemAdministratorTests
{
    [Fact]
    public async Task ExistingRootAdministratorsAreUpgradedOnceAndTheLastSystemAdministratorIsProtected()
    {
        var actor = new AccountingFoundationTests.TestActor();
        await using var app = await WorkspaceUiTests.StartAsync(configureServices: s => s.AddSingleton<ICurrentUserService>(actor));
        await using var scope = app.Services.CreateAsyncScope();
        var sp = scope.ServiceProvider;
        var users = sp.GetRequiredService<UserManager<ApplicationUser>>();
        var initializer = sp.GetRequiredService<SystemAdministratorInitializer>();
        var admin = (await users.FindByNameAsync("ui-admin"))!;
        var reader = (await users.FindByNameAsync("ui-reader"))!;
        var previousPassword = admin.PasswordHash;
        var previousStamp = admin.SecurityStamp;
        var roleManager = sp.GetRequiredService<RoleManager<NEXT.Infrastructure.Identity.Entities.Role>>();
        Assert.True((await roleManager.CreateAsync(new NEXT.Infrastructure.Identity.Entities.Role { Id = Guid.NewGuid(), Name = "SystemAdmin" })).Succeeded);
        await initializer.InitializeAsync();
        var systemRole = (await roleManager.FindByNameAsync(SystemRoles.SystemAdmin))!;
        Assert.True(systemRole.IsSystem);
        Assert.Equal(SystemRoles.SystemAdmin, systemRole.Name);
        Assert.True(await users.IsInRoleAsync(admin, SystemRoles.SystemAdmin));
        Assert.Equal(previousPassword, admin.PasswordHash);
        Assert.NotEqual(previousStamp, admin.SecurityStamp);
        Assert.True((await users.AddToRoleAsync(reader, SystemRoles.StoreAdmin)).Succeeded);
        await initializer.InitializeAsync();
        Assert.False(await users.IsInRoleAsync(reader, SystemRoles.SystemAdmin));
        Assert.Single(await users.GetUsersInRoleAsync(SystemRoles.SystemAdmin));
        actor.UserId = reader.Id;
        await Assert.ThrowsAsync<UnprocessableEntityException>(() => sp.GetRequiredService<IUserManagementService>()
            .ReplaceRolesAsync(reader.Id, [SystemRoles.StoreAdmin, SystemRoles.SystemAdmin], [SystemRoles.StoreAdmin], default));
        actor.UserId = admin.Id;
        var removed = await sp.GetRequiredService<IUserManagementService>().ReplaceRolesAsync(admin.Id, [SystemRoles.StoreAdmin],
            [SystemRoles.StoreAdmin, SystemRoles.SystemAdmin], default);
        Assert.False(removed.Succeeded);
        Assert.True(await sp.GetRequiredService<IAdministratorLookup>().IsLastActiveAsync(admin.Id, default));
        await Assert.ThrowsAsync<UnprocessableEntityException>(() => sp.GetRequiredService<IUserManagementService>().SetActiveAsync(admin.Id, false, true));
        Assert.True(await users.IsInRoleAsync(admin, SystemRoles.SystemAdmin));
        Assert.True((await sp.GetRequiredService<NEXTDbContext>().Users.SingleAsync(u => u.Id == admin.Id)).IsActive);
        Assert.True((await users.RemoveFromRoleAsync(admin, SystemRoles.StoreAdmin)).Succeeded);
        using var client = WorkspaceUiTests.Client(app);
        await WorkspaceUiTests.Login(client, "ui-admin");
        Assert.Equal(System.Net.HttpStatusCode.OK, (await client.GetAsync("/Customers")).StatusCode);
    }
    [Theory]
    [InlineData("متجر_1", true)]
    [InlineData("merchant-01", true)]
    [InlineData("merchant user", false)]
    [InlineData("merchant\n", false)]
    [InlineData("a\u202Eb", false)]
    public async Task UserNamesSupportArabicAndRejectWhitespaceAndControlCharacters(string name, bool allowed)
    {
        await using var app = await WorkspaceUiTests.StartAsync();
        await using var scope = app.Services.CreateAsyncScope();
        var users = scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>();
        var validator = Assert.Single(users.UserValidators.OfType<UnicodeUserNameValidator>());
        Assert.Equal(allowed, (await validator.ValidateAsync(users, new ApplicationUser { UserName = name })).Succeeded);
    }
}
