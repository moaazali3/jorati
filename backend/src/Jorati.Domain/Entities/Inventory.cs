using Jorati.Domain.Common;
using Jorati.Domain.Events;

namespace Jorati.Domain.Entities;

public class Inventory : AggregateRoot<Guid>
{
    public Guid MedicationId { get; private set; }
    public decimal CurrentQuantity { get; private set; }
    public string Unit { get; private set; } = string.Empty;
    public decimal LowStockThreshold { get; private set; }
    public DateTime? RefillReminderTimeUtc { get; private set; }
    public DateTime? ExpiryDate { get; private set; }

    private readonly List<InventoryLog> _logs = [];
    public IReadOnlyCollection<InventoryLog> Logs => _logs.AsReadOnly();

    private Inventory() : base() { }

    public static Inventory Create(
        Guid id,
        Guid medicationId,
        decimal initialQuantity,
        string unit,
        decimal lowStockThreshold,
        DateTime? expiryDate = null,
        DateTime? refillReminderTimeUtc = null)
    {
        var inventory = new Inventory
        {
            Id = id == Guid.Empty ? Guid.NewGuid() : id,
            MedicationId = medicationId,
            CurrentQuantity = initialQuantity,
            Unit = unit.Trim(),
            LowStockThreshold = lowStockThreshold,
            ExpiryDate = expiryDate,
            RefillReminderTimeUtc = refillReminderTimeUtc,
            CreatedAtUtc = DateTime.UtcNow
        };

        inventory._logs.Add(InventoryLog.Create(
            Guid.NewGuid(),
            medicationId,
            initialQuantity,
            "initial_stock"));

        return inventory;
    }

    public void DeductDose(decimal amount, Guid userId, string medicationName)
    {
        CurrentQuantity = Math.Max(0, CurrentQuantity - amount);
        UpdatedAtUtc = DateTime.UtcNow;

        _logs.Add(InventoryLog.Create(
            Guid.NewGuid(),
            MedicationId,
            -amount,
            "dose_taken"));

        if (CurrentQuantity <= LowStockThreshold)
        {
            AddDomainEvent(new LowStockDomainEvent(MedicationId, userId, medicationName, CurrentQuantity, LowStockThreshold));
        }
    }

    public void Refill(decimal amount)
    {
        if (amount <= 0) return;

        CurrentQuantity += amount;
        UpdatedAtUtc = DateTime.UtcNow;

        _logs.Add(InventoryLog.Create(
            Guid.NewGuid(),
            MedicationId,
            amount,
            "manual_refill"));
    }

    public void AdjustStock(decimal newQuantity, string reason = "manual_adjustment")
    {
        var difference = newQuantity - CurrentQuantity;
        CurrentQuantity = Math.Max(0, newQuantity);
        UpdatedAtUtc = DateTime.UtcNow;

        _logs.Add(InventoryLog.Create(
            Guid.NewGuid(),
            MedicationId,
            difference,
            reason));
    }
}
