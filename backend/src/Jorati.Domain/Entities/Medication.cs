using Jorati.Domain.Common;
using Jorati.Domain.Enums;

namespace Jorati.Domain.Entities;

public class Medication : AggregateRoot<Guid>, ISoftDeletable
{
    public Guid UserId { get; private set; }
    public string Name { get; private set; } = string.Empty;
    public MedicationForm Form { get; private set; }
    public string Strength { get; private set; } = string.Empty;
    public decimal DoseAmount { get; private set; }
    public string DoseUnit { get; private set; } = string.Empty;
    public string? Notes { get; private set; }
    public string? Instructions { get; private set; }
    public string? ColorTag { get; private set; }
    public string? PhotoUrl { get; private set; }
    public bool IsCritical { get; private set; }
    public bool IsActive { get; private set; } = true;
    public DateTime StartDate { get; private set; }
    public DateTime? EndDate { get; private set; }

    public bool IsDeleted { get; set; }
    public DateTime? DeletedAtUtc { get; set; }

    public DoseSchedule? Schedule { get; private set; }
    public Inventory? Inventory { get; private set; }

    private readonly List<DoseEvent> _doseEvents = [];
    public IReadOnlyCollection<DoseEvent> DoseEvents => _doseEvents.AsReadOnly();

    private Medication() : base() { }

    public static Medication Create(
        Guid id,
        Guid userId,
        string name,
        MedicationForm form,
        string strength,
        decimal doseAmount,
        string doseUnit,
        string? notes,
        string? instructions,
        string? colorTag,
        string? photoUrl,
        bool isCritical,
        DateTime startDate,
        DateTime? endDate = null)
    {
        return new Medication
        {
            Id = id == Guid.Empty ? Guid.NewGuid() : id,
            UserId = userId,
            Name = name.Trim(),
            Form = form,
            Strength = strength.Trim(),
            DoseAmount = doseAmount,
            DoseUnit = doseUnit.Trim(),
            Notes = notes?.Trim(),
            Instructions = instructions?.Trim(),
            ColorTag = colorTag?.Trim(),
            PhotoUrl = photoUrl?.Trim(),
            IsCritical = isCritical,
            StartDate = startDate,
            EndDate = endDate,
            IsActive = true,
            CreatedAtUtc = DateTime.UtcNow
        };
    }

    public void UpdateDetails(
        string name,
        MedicationForm form,
        string strength,
        decimal doseAmount,
        string doseUnit,
        string? notes,
        string? instructions,
        string? colorTag,
        string? photoUrl,
        bool isCritical,
        DateTime startDate,
        DateTime? endDate)
    {
        Name = name.Trim();
        Form = form;
        Strength = strength.Trim();
        DoseAmount = doseAmount;
        DoseUnit = doseUnit.Trim();
        Notes = notes?.Trim();
        Instructions = instructions?.Trim();
        ColorTag = colorTag?.Trim();
        PhotoUrl = photoUrl?.Trim();
        IsCritical = isCritical;
        StartDate = startDate;
        EndDate = endDate;
        UpdatedAtUtc = DateTime.UtcNow;
    }

    public void SetSchedule(DoseSchedule schedule)
    {
        Schedule = schedule;
        UpdatedAtUtc = DateTime.UtcNow;
    }

    public void SetInventory(Inventory inventory)
    {
        Inventory = inventory;
        UpdatedAtUtc = DateTime.UtcNow;
    }

    public void ToggleActive(bool isActive)
    {
        IsActive = isActive;
        UpdatedAtUtc = DateTime.UtcNow;
    }

    public void SoftDelete()
    {
        IsDeleted = true;
        DeletedAtUtc = DateTime.UtcNow;
        IsActive = false;
        UpdatedAtUtc = DateTime.UtcNow;
    }
}
