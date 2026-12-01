using NEXT.Application.Abstractions.Context;

namespace NEXT.Infrastructure.Identity;

public sealed class RootApplicationInitializer(TemporaryAdministratorBootstrapper development, SystemAdministratorInitializer administrators) : IApplicationInitializer
{
    public async Task InitializeAsync(CancellationToken ct = default)
    {
        await development.InitializeAsync(ct);
        await administrators.InitializeAsync(ct);
    }
}
