using Microsoft.AspNetCore.Identity;
using NEXT.Application.Abstractions.Context;
using NEXT.Application.Exceptions;
using NEXT.Application.Security;
using NEXT.Infrastructure.Identity.Entities;

namespace NEXT.Infrastructure.Identity;

public sealed class SystemAdministratorGuard(UserManager<ApplicationUser> users, ICurrentUserService actor, ICurrentStore store)
{
    public async Task RequireAsync(CancellationToken ct = default)
    {
        ct.ThrowIfCancellationRequested();
        var user = actor.UserId is { } id ? await users.FindByIdAsync(id.ToString()) : null;
        if (!store.IsDefault || user is null || !user.IsActive || user.DeletedAt.HasValue ||
            user.RequiresAdministratorUnlock || user.MustChangePassword || user.LockoutEnd > DateTimeOffset.UtcNow ||
            !await users.IsInRoleAsync(user, SystemRoles.SystemAdmin))
            throw new UnprocessableEntityException("SystemAdministratorRequired");
    }
    public async Task ProtectAsync(ApplicationUser user, CancellationToken ct = default)
    {
        if (await users.IsInRoleAsync(user, SystemRoles.SystemAdmin)) await RequireAsync(ct);
    }
}
