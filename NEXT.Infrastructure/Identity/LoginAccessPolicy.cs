using NEXT.Infrastructure.Identity.Entities;
using System.Net;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Identity;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.Hosting;
using NEXT.Application.Abstractions.Identity;
using NEXT.Domain.Entities;
using NEXT.Infrastructure.Persistence;

namespace NEXT.Infrastructure.Identity;

public sealed class LoginAccessPolicy(UserManager<ApplicationUser> users, IHostEnvironment environment,
    IConfiguration configuration, IHttpContextAccessor context) : ILoginAccessPolicy
{
    public const string TemporaryClaim = "next:temporary-administrator";

    public Task<bool> CanSignInAsync(Guid userId) => StorageErrors.ExecuteAsync(() => CanSignInCoreAsync(userId));
    private async Task<bool> CanSignInCoreAsync(Guid userId)
    {
        var user = await users.FindByIdAsync(userId.ToString());
        if (user is null
            || !user.IsActive
            || user.RequiresAdministratorUnlock
            || user.MustChangePassword
            || user.LockoutEnd > DateTimeOffset.UtcNow
            || user.DeletedAt is not null)
        {
            return false;
        }
        if (!(await users.GetClaimsAsync(user)).Any(x => x.Type == TemporaryClaim))
        {
            return true;
        }
        if (!environment.IsDevelopment()
            || !configuration.GetValue<bool>("DevelopmentAccess:Enabled"))
        {
            return false;
        }
        if (context.HttpContext?.Connection.RemoteIpAddress is { } address
            && !IPAddress.IsLoopback(address))
        {
            return false;
        }
        foreach (var role in NEXT.Application.Security.SystemRoles.Administrators(configuration))
            if ((await users.GetUsersInRoleAsync(role)).Any(x => x.Id != user.Id && x.IsActive && x.DeletedAt is null)) return false;
        return true;
    }
}
