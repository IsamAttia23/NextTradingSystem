using NEXT.Application.Common.QueryModels;
using NEXT.Application.DTOs.Stores;

namespace NEXT.Application.QueryModels;

public sealed class StoreQuery : PaginationQuery
{
    public StoreState? State { get; set; }
    public override IReadOnlyList<string> GetSortFields() => ["Name", "OwnerUserName", "State"];
}
