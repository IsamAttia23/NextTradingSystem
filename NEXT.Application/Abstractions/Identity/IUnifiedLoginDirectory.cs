using NEXT.Application.DTOs.Authentication;

namespace NEXT.Application.Abstractions.Identity;

public interface IUnifiedLoginDirectory
{
    bool IsEnabled { get; }
    Task<IReadOnlyList<WorkspaceLoginTarget>> ResolveAsync(LoginDto input, CancellationToken ct);
}
