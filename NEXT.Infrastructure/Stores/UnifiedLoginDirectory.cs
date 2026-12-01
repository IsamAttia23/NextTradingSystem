using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Logging;
using NEXT.Application.Abstractions.Context;
using NEXT.Application.Abstractions.Identity;
using NEXT.Application.DTOs.Authentication;
using NEXT.Application.DTOs.Stores;
using NEXT.Application.Exceptions;
using NEXT.Application.Validation;
using NEXT.Domain.Entities;
using NEXT.Infrastructure.Identity.Entities;
using NEXT.Infrastructure.Identity.Security.Cryptography;
using NEXT.Infrastructure.Identity.Security.Storage;
using NEXT.Infrastructure.Persistence;
using Npgsql;

namespace NEXT.Infrastructure.Stores;

// Discovery never signs in, moves a DbContext between databases, or returns names for invalid credentials.
// The browser then performs a normal, antiforgery-protected login in the verified workspace.
public sealed class UnifiedLoginDirectory(ICurrentStore current, StoreServerSettings server, StoreCatalog catalog,
    UserManager<ApplicationUser> rootUsers, NEXTDbContext rootDb, IServiceScopeFactory scopes,
    SecurityRequestLimiter limiter, IRequestMetadataService metadata, TimeProvider clock,
    IEntityValidator<LoginDto> validator, SecuritySecrets secrets, ILogger<UnifiedLoginDirectory> logger,
    IUserManagementService rootManagement, IOtpService rootOtp) : IUnifiedLoginDirectory
{
    private static readonly Lazy<string> DummyHash = new(() => new PasswordHasher<ApplicationUser>()
        .HashPassword(new ApplicationUser(), SecuritySecrets.NewToken()));
    public bool IsEnabled => server.Enabled;

    public async Task<IReadOnlyList<WorkspaceLoginTarget>> ResolveAsync(LoginDto input, CancellationToken ct)
    {
        if (!IsEnabled || !current.IsDefault) return [];
        validator.Validate(input);
        var name = input.UserName.Trim();
        if (input.Password.Length > 1024) return [];
        var ip = metadata.IpAddress ?? "internal";
        var subject = "unified-login:credential:" + rootUsers.NormalizeName(name) + ":" + ip;
        if (!await limiter.AllowAsync("unified-login:ip:" + ip, 60, TimeSpan.FromMinutes(15), TimeSpan.Zero, ct) ||
            !await limiter.AllowAsync(subject, 5, TimeSpan.FromMinutes(15), TimeSpan.Zero, ct))
            throw new ConflictException("UnifiedLoginRateLimited");
        var rootUser = await rootUsers.FindByNameAsync(name);
        var rootProbe = rootUser is null ? (Match: false, Challenge: (Guid?)null) : await ProbeAsync(rootUser, rootUsers, rootDb, secrets, input.Password, ct);
        if (rootProbe.Match)
        {
            await limiter.ResetAsync(subject, ct);
            return [new("root", "", null)];
        }
        IReadOnlyList<StoreRegistration> stores = await catalog.ListAsync(ct);
        List<WorkspaceLoginTarget> matches = [];
        List<(StoreRegistration? Store, string Name, Guid? Challenge)> failures = [];
        if (rootUser is not null && Eligible(rootUser) && (!rootUser.MustChangePassword || rootProbe.Challenge.HasValue))
            failures.Add((null, rootUser.UserName!, rootProbe.Challenge));
        var foundUser = rootUser is not null;
        var unavailable = false;
        using var deadline = CancellationTokenSource.CreateLinkedTokenSource(ct);
        deadline.CancelAfter(TimeSpan.FromSeconds(20));
        foreach (var store in stores.Where(s => s.State == StoreState.Active))
        {
            try
            {
                await using var scope = scopes.CreateAsyncScope();
                // A logged-in main administrator must not become the auditing actor in another database.
                scope.ServiceProvider.GetRequiredService<StoreContext>().Select(store, provisioning: true);
                var users = scope.ServiceProvider.GetRequiredService<UserManager<ApplicationUser>>();
                var user = await users.FindByNameAsync(name).WaitAsync(deadline.Token);
                if (user is null) continue;
                foundUser = true;
                var probe = await ProbeAsync(user, users, scope.ServiceProvider.GetRequiredService<NEXTDbContext>(),
                    scope.ServiceProvider.GetRequiredService<SecuritySecrets>(), input.Password, deadline.Token);
                if (probe.Match) matches.Add(new(store.Id.ToString("N"), store.Name, store.Slug));
                else if (Eligible(user) && (!user.MustChangePassword || probe.Challenge.HasValue))
                    failures.Add((store, user.UserName!, probe.Challenge));
            }
            catch (Exception error) when (error is NpgsqlException or TimeoutException)
            {
                unavailable = true;
                logger.LogWarning("A workspace was unavailable during unified login discovery.");
            }
            catch (OperationCanceledException) when (!ct.IsCancellationRequested)
            {
                throw new DependencyUnavailableException("UnifiedLoginUnavailable");
            }
        }
        // Preserve the existing persistent lockout/OTP counters, including attempts from different clients.
        // A successful match never records failures against other accounts with the same username.
        if (matches.Count == 0 && !unavailable)
        {
            foreach (var failure in failures)
            {
                if (failure.Store is null) await RecordFailureAsync(rootManagement, rootOtp, failure.Name, failure.Challenge, input.Password, ct);
                else
                {
                    await using var scope = scopes.CreateAsyncScope();
                    scope.ServiceProvider.GetRequiredService<StoreContext>().Select(failure.Store, provisioning: true);
                    await RecordFailureAsync(scope.ServiceProvider.GetRequiredService<IUserManagementService>(), scope.ServiceProvider.GetRequiredService<IOtpService>(),
                        failure.Name, failure.Challenge, input.Password, ct);
                }
            }
        }
        if (unavailable) throw new DependencyUnavailableException("UnifiedLoginUnavailable");
        if (matches.Count > 0) await limiter.ResetAsync(subject, ct);
        if (matches.Count > 1) throw new ConflictException("UnifiedLoginAmbiguous");
        else if (!foundUser) rootUsers.PasswordHasher.VerifyHashedPassword(new ApplicationUser(), DummyHash.Value, input.Password);
        return matches;
    }

    private async Task<(bool Match, Guid? Challenge)> ProbeAsync(ApplicationUser user, UserManager<ApplicationUser> users, NEXTDbContext db,
        SecuritySecrets scopedSecrets, string password, CancellationToken ct)
    {
        var now = clock.GetUtcNow();
        if (!Eligible(user)) return (false, null);
        if (user.MustChangePassword)
        {
            if (password.Length != 5 || password.Any(c => c is < '0' or > '9')) return (false, null);
            var challenge = await db.OtpChallenges.AsNoTracking().Where(c => c.UserId == user.Id &&
                c.Purpose == (int)OtpPurpose.EmailVerification && c.UsedAt == null && c.RevokedAt == null &&
                c.ExpiresAt > now && c.FailedAttempts < 3).OrderByDescending(c => c.CreatedAt).FirstOrDefaultAsync(ct);
            return (challenge is not null && challenge.CredentialStamp == user.SecurityStamp && challenge.Email == user.Email &&
                SecuritySecrets.Matches(challenge.SecretDigest, scopedSecrets.OtpFingerprint(challenge.Id, challenge.UserId,
                    challenge.Purpose, challenge.CredentialStamp, challenge.Email, password)), challenge?.Id);
        }
        // Do not rehash or mutate an account during discovery. Normal login performs all session and MFA checks.
        return (!string.IsNullOrEmpty(user.PasswordHash) &&
            users.PasswordHasher.VerifyHashedPassword(user, user.PasswordHash, password) != PasswordVerificationResult.Failed, null);
    }
    private bool Eligible(ApplicationUser user) => user.IsActive && !user.DeletedAt.HasValue &&
        !user.RequiresAdministratorUnlock && !(user.LockoutEnd > clock.GetUtcNow());

    private static async Task RecordFailureAsync(IUserManagementService management, IOtpService otp, string name,
        Guid? challenge, string password, CancellationToken ct)
    {
        if (challenge.HasValue) await otp.VerifyAsync(challenge.Value, password, OtpPurpose.EmailVerification, ct);
        else await management.PrepareLoginAsync(name, password, ct: ct);
    }
}
