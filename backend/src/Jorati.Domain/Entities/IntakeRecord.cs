using Jorati.Domain.Common;

namespace Jorati.Domain.Entities;

public class IntakeRecord : BaseEntity<Guid>
{
    public Guid DoseEventId { get; private set; }
    public Guid UserId { get; private set; }
    public DateTime TakenAtUtc { get; private set; }
    public decimal AmountTaken { get; private set; }
    public string? Note { get; private set; }
    public string Source { get; private set; } = "self";

    private IntakeRecord() : base() { }

    public static IntakeRecord Create(
        Guid id,
        Guid doseEventId,
        Guid userId,
        DateTime takenAtUtc,
        decimal amountTaken,
        string? note,
        string source)
    {
        return new IntakeRecord
        {
            Id = id == Guid.Empty ? Guid.NewGuid() : id,
            DoseEventId = doseEventId,
            UserId = userId,
            TakenAtUtc = takenAtUtc,
            AmountTaken = amountTaken,
            Note = note?.Trim(),
            Source = string.IsNullOrWhiteSpace(source) ? "self" : source.Trim(),
            CreatedAtUtc = DateTime.UtcNow
        };
    }
}
