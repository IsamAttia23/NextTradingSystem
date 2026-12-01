using NEXT.Application.Abstractions.Services;
using NEXT.Application.DTOs.Stores;
using NEXT.Application.QueryModels;
using NEXT.web.Models;

namespace NEXT.web.Services;

public sealed class StoresPresenter(IStoreManagement stores, TablePresenter tables)
{
    public async Task<TableModel> IndexAsync(StoreQuery query, Func<string, object?, string> route, CancellationToken ct)
    {
        var page = await stores.PageAsync(query, ct);
        var table = await tables.BuildAsync("TrialStores", ["Name", "UserName", "Status"], page, query, s =>
        {
            List<UiAction> actions = [new("Details", route("Details", new { s.Id }))];
            if (s.State is StoreState.Active or StoreState.Disabled)
            {
                actions.Add(new("StoreOwnerSetup", route("SetupOwner", new { s.Id })));
                actions.Add(new(s.State == StoreState.Active ? "DisableStore" : "EnableStore", route("Activate", new { s.Id })));
            }
            else actions.Add(new("RetryStoreProvisioning", route("Create", new { s.Id })));
            return new TableRow([s.Name, s.OwnerUserName, "StoreState" + s.State], actions);
        }, [new("Name", "Name"), new("OwnerUserName", "UserName"), new("State", "Status")], ct,
            new("CreateStore", route("Create", null)));
        return table with { Description = "TrialStoresHint", SectionLabel = "SystemGroup", CssClass = "store-list-table" };
    }
}
