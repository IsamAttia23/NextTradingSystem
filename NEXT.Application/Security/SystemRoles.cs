using Microsoft.Extensions.Configuration;

namespace NEXT.Application.Security;

public static class SystemRoles
{
    public const string SystemAdmin = "systemAdmin";
    public const string StoreAdmin = "Admin";
    public static bool IsSystemAdmin(string? role) => string.Equals(role?.Trim(), SystemAdmin, StringComparison.OrdinalIgnoreCase);
    public static string[] Administrators(IConfiguration configuration) =>
        configuration.GetSection("Security:AdministratorRoles").GetChildren().Select(r => r.Value).OfType<string>()
        .Append(StoreAdmin).Append(SystemAdmin).Where(r => !string.IsNullOrWhiteSpace(r)).Select(r => r.Trim()).Distinct(StringComparer.OrdinalIgnoreCase).ToArray();
}
