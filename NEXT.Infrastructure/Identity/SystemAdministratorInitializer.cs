using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using NEXT.Application.Abstractions.Context;
using NEXT.Application.Security;
using NEXT.Domain.Entities;
using NEXT.Infrastructure.Identity.Entities;
using NEXT.Infrastructure.Persistence;

namespace NEXT.Infrastructure.Identity;

public sealed class SystemAdministratorInitializer(NEXTDbContext db, UserManager<ApplicationUser> users,
    RoleManager<Role> roles, ICurrentStore store, IConfiguration configuration)
{
    private const string Marker = "Security.SystemAdminInitialized";
    public async Task InitializeAsync(CancellationToken ct = default)
    {
        if (!store.IsDefault) return;
        await using var transaction = db.Database.IsRelational() ? await db.Database.BeginTransactionAsync(ct) : null;
        if (db.Database.IsRelational())
            await db.Database.ExecuteSqlRawAsync("SELECT pg_advisory_xact_lock(6931757248321)", ct);
        var systemRole = await roles.FindByNameAsync(SystemRoles.SystemAdmin);
        if (systemRole is null)
            Require(await roles.CreateAsync(new Role { Id = Guid.NewGuid(), Name = SystemRoles.SystemAdmin, IsSystem = true }));
        else if (!systemRole.IsSystem || systemRole.Name != SystemRoles.SystemAdmin)
        {
            systemRole.IsSystem = true;
            systemRole.Name = SystemRoles.SystemAdmin;
            Require(await roles.UpdateAsync(systemRole));
            foreach (var member in await users.GetUsersInRoleAsync(SystemRoles.SystemAdmin))
                Require(await users.UpdateSecurityStampAsync(member));
        }
        if (!await db.SystemSettings.AnyAsync(s => s.Key == Marker, ct))
        {
            var assigned = await users.GetUsersInRoleAsync(SystemRoles.SystemAdmin);
            if (assigned.Count == 0)
            {
                // These users already managed all stores before the systemAdmin role was introduced.
                var existing = new Dictionary<Guid, ApplicationUser>();
                foreach (var name in SystemRoles.Administrators(configuration).Where(r => !SystemRoles.IsSystemAdmin(r)))
                    if (await roles.RoleExistsAsync(name))
                        foreach (var user in await users.GetUsersInRoleAsync(name))
                            if (user.IsActive && user.DeletedAt is null) existing[user.Id] = user;
                foreach (var user in existing.Values)
                {
                    Require(await users.AddToRoleAsync(user, SystemRoles.SystemAdmin));
                    Require(await users.UpdateSecurityStampAsync(user));
                }
                if (existing.Count == 0)
                {
                    if (transaction is not null) await transaction.CommitAsync(ct);
                    return;
                }
            }
            db.SystemSettings.Add(new SystemSetting { Key = Marker, Category = "Security", ValueJson = "true" });
            await db.SaveChangesAsync(ct);
        }
        if (transaction is not null) await transaction.CommitAsync(ct);
    }
    private static void Require(IdentityResult result)
    {
        if (!result.Succeeded) throw new InvalidOperationException("System administrator initialization failed: " + string.Join(",", result.Errors.Select(e => e.Code)));
    }
}
