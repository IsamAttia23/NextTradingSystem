using System.ComponentModel.DataAnnotations;

namespace NEXT.Application.DTOs.Stores;

public sealed class StoreOwnerSetupInput
{
    public Guid Id { get; set; }
    public int Version { get; set; }
    [Required, StringLength(128, MinimumLength = 10)] public string Password { get; set; } = "";
}
