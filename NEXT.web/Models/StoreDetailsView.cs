using NEXT.Application.DTOs.Stores;

namespace NEXT.web.Models;

public sealed record StoreDetailsView(TrialStoreView Store, StoreOwnerStatusView Owner);
