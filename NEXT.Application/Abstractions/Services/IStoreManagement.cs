using NEXT.Application.DTOs.Stores;

namespace NEXT.Application.Abstractions.Services;

public interface IStoreManagement
{
    bool IsAvailable { get; }
    Task<IReadOnlyList<TrialStoreView>> ListAsync(CancellationToken ct);
    Task<TrialStoreView?> FindAsync(Guid id, CancellationToken ct);
    Task<TrialStoreView> CreateAsync(CreateStoreInput input, Guid actorId, CancellationToken ct);
    Task<NEXT.Application.Common.QueryModels.TPaginationQueryModel<TrialStoreView>> PageAsync(NEXT.Application.QueryModels.StoreQuery query, CancellationToken ct);
    Task<StoreOwnerStatusView> OwnerStatusAsync(Guid id, CancellationToken ct);
    Task SetupOwnerAsync(StoreOwnerSetupInput input, CancellationToken ct);
    Task SetActiveAsync(StoreActivationInput input, CancellationToken ct);
}
