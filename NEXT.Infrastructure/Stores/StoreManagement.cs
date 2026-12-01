using NEXT.Application.Abstractions.Context;
using NEXT.Application.Abstractions.Services;
using NEXT.Application.DTOs.Stores;
using NEXT.Application.Exceptions;

namespace NEXT.Infrastructure.Stores;

public sealed class StoreManagement(StoreCatalog catalog, StoreProvisioningService provisioning,
    StoreServerSettings server, ICurrentStore current, NEXT.Infrastructure.Identity.SystemAdministratorGuard systemGuard, NEXT.Application.Validation.IEntityValidator<NEXT.Application.QueryModels.StoreQuery> validator) : IStoreManagement
{
    public bool IsAvailable => current.IsDefault && server.Enabled;

    public async Task<IReadOnlyList<TrialStoreView>> ListAsync(CancellationToken ct)
    {
        RequireRoot();
        await systemGuard.RequireAsync(ct);
        return (await catalog.ListAsync(ct)).Select(View).ToArray();
    }

    public async Task<TrialStoreView?> FindAsync(Guid id, CancellationToken ct)
    {
        RequireRoot();
        await systemGuard.RequireAsync(ct);
        return await catalog.FindAsync(id, ct) is { } store ? View(store) : null;
    }

    public async Task<TrialStoreView> CreateAsync(CreateStoreInput input, Guid actorId, CancellationToken ct)
    {
        RequireRoot();
        await systemGuard.RequireAsync(ct);
        return View(await provisioning.CreateAsync(input, actorId, ct));
    }

    public async Task SetActiveAsync(StoreActivationInput input, CancellationToken ct)
    {
        RequireRoot();
        await systemGuard.RequireAsync(ct);
        var store = await catalog.FindAsync(input.Id, ct) ?? throw new NotFoundException("StoreUnavailable");
        if (store.State is not (StoreState.Active or StoreState.Disabled)) throw new ConflictException("StoreCreationUnavailable");
        if (store.Version != input.Version) throw new ConflictException("StoreChanged");
        if ((store.State == StoreState.Active) == input.Active) return;
        await catalog.ChangeStateAsync(input.Id, input.Active ? StoreState.Active : StoreState.Disabled, input.Version, ct);
    }

    public async Task<NEXT.Application.Common.QueryModels.TPaginationQueryModel<TrialStoreView>> PageAsync(NEXT.Application.QueryModels.StoreQuery query, CancellationToken ct)
    {
        validator.Validate(query);
        var all = await ListAsync(ct);
        IEnumerable<TrialStoreView> rows = all;
        if (query.State.HasValue) rows = rows.Where(s => s.State == query.State.Value);
        if (!string.IsNullOrWhiteSpace(query.SearchTerm))
        {
            var term = query.SearchTerm.Trim();
            rows = rows.Where(s => s.Name.Contains(term, StringComparison.OrdinalIgnoreCase) || s.OwnerName.Contains(term, StringComparison.OrdinalIgnoreCase) ||
                s.OwnerUserName.Contains(term, StringComparison.OrdinalIgnoreCase) || s.OwnerEmail.Contains(term, StringComparison.OrdinalIgnoreCase) || s.Slug.Contains(term, StringComparison.OrdinalIgnoreCase));
        }
        Func<TrialStoreView, string> key = query.SortBy?.ToLowerInvariant() switch { "ownerusername" => s => s.OwnerUserName, "state" => s => ((int)s.State).ToString(), _ => s => s.Name };
        rows = query.SortDirection == NEXT.Domain.Enums.SortDirection.Descending ? rows.OrderByDescending(key).ThenBy(s => s.Id) : rows.OrderBy(key).ThenBy(s => s.Id);
        var total = rows.Count();
        var pages = Math.Max(1, (int)Math.Ceiling(total / (double)query.PageSize));
        var page = Math.Min(query.PageNumber, pages);
        return new() { Data = rows.Skip((page - 1) * query.PageSize).Take(query.PageSize).ToList(), PageNumber = page, PageSize = query.PageSize, TotalCount = total, TotalPages = pages };
    }

    public async Task<StoreOwnerStatusView> OwnerStatusAsync(Guid id, CancellationToken ct)
    {
        RequireRoot();
        await systemGuard.RequireAsync(ct);
        var store = await catalog.FindAsync(id, ct) ?? throw new NotFoundException("StoreUnavailable");
        return await provisioning.OwnerStatusAsync(store, ct);
    }

    public async Task SetupOwnerAsync(StoreOwnerSetupInput input, CancellationToken ct)
    {
        RequireRoot();
        await systemGuard.RequireAsync(ct);
        var store = await catalog.FindAsync(input.Id, ct) ?? throw new NotFoundException("StoreUnavailable");
        if (store.Version != input.Version) throw new ConflictException("StoreChanged");
        await provisioning.SetupOwnerAsync(store, input.Password, ct);
    }

    private void RequireRoot()
    {
        if (!IsAvailable) throw new ConflictException("StoreCreationUnavailable");
    }

    private static TrialStoreView View(StoreRegistration store) => new(store.Id, store.Name, store.Slug,
        store.State, store.OwnerName, store.OwnerUserName, store.OwnerEmail, store.Version);
}
