using Microsoft.AspNetCore.Identity;
using System.Text.RegularExpressions;
using NEXT.Infrastructure.Identity.Entities;

namespace NEXT.Infrastructure.Identity;

public sealed partial class UnicodeUserNameValidator(IdentityErrorDescriber errors) : IUserValidator<ApplicationUser>
{
    [GeneratedRegex(@"\A[\p{L}\p{M}\p{Nd}._@+\-]+\z", RegexOptions.CultureInvariant)]
    private static partial Regex Allowed();
    public async Task<IdentityResult> ValidateAsync(UserManager<ApplicationUser> manager, ApplicationUser user)
    {
        var name = await manager.GetUserNameAsync(user);
        return name is { Length: > 0 and <= 256 } && Allowed().IsMatch(name)
            ? IdentityResult.Success : IdentityResult.Failed(errors.InvalidUserName(name ?? ""));
    }
}
