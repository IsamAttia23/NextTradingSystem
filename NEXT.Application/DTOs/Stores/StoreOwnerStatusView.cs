namespace NEXT.Application.DTOs.Stores;

public sealed record StoreOwnerStatusView(bool Exists, bool CanSignIn, bool IsStoreAdmin);
