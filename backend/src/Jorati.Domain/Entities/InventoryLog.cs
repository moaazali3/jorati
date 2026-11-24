using Jorati.Domain.Common;

namespace Jorati.Domain.Entities;

public class InventoryLog : BaseEntity<Guid>
{
    public Guid MedicationId { get; private set; }
    public decimal ChangedQuantity { get; private set; }
    public string Type { get; private set; } = string.Empty;

    private InventoryLog() : base() { }

    public static InventoryLog Create(
        Guid id,
        Guid medicationId,
        decimal changedQuantity,
        string type)
    {
        return new InventoryLog
        {
            Id = id == Guid.Empty ? Guid.NewGuid() : id,
            MedicationId = medicationId,
            ChangedQuantity = changedQuantity,
            Type = type,
            CreatedAtUtc = DateTime.UtcNow
        };
    }
}
