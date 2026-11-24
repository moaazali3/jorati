using Jorati.Domain.Common;
using Jorati.Domain.Enums;
using Jorati.Domain.Events;

namespace Jorati.Domain.Entities;

public class DoseEvent : AggregateRoot<Guid>, ISoftDeletable
{
    public Guid MedicationId { get; private set; }
    public Guid UserId { get; private set; }
    public DateTime ScheduledAtUtc { get; private set; }
    public string LocalWallClock { get; private set; } = string.Empty;
    public string TimezoneId { get; private set; } = "Africa/Cairo";
    public DoseStatus Status { get; private set; } = DoseStatus.Pending;
    public int? NotificationId { get; private set; }
    public DateTime? ResolvedAtUtc { get; private set; }
    public string? ResolvedBy { get; private set; }

    public bool IsDeleted { get; set; }
    public DateTime? DeletedAtUtc { get; set; }

    public IntakeRecord? IntakeRecord { get; private set; }

    private DoseEvent() : base() { }

    public static DoseEvent Create(
        Guid id,
        Guid medicationId,
        Guid userId,
        DateTime scheduledAtUtc,
        string localWallClock,
        string timezoneId,
        int? notificationId = null)
    {
        return new DoseEvent
        {
            Id = id == Guid.Empty ? Guid.NewGuid() : id,
            MedicationId = medicationId,
            UserId = userId,
            ScheduledAtUtc = scheduledAtUtc,
            LocalWallClock = localWallClock,
            TimezoneId = timezoneId,
            Status = DoseStatus.Pending,
            NotificationId = notificationId,
            CreatedAtUtc = DateTime.UtcNow
        };
    }

    public Result MarkTaken(decimal amountTaken, string resolvedBy = "self", string? note = null, string source = "mobile")
    {
        if (Status == DoseStatus.Taken)
            return Result.Failure(Error.Conflict("Dose.AlreadyTaken", "This dose has already been recorded as taken."));

        Status = DoseStatus.Taken;
        ResolvedAtUtc = DateTime.UtcNow;
        ResolvedBy = resolvedBy;
        UpdatedAtUtc = DateTime.UtcNow;

        IntakeRecord = IntakeRecord.Create(
            Guid.NewGuid(),
            Id,
            UserId,
            ResolvedAtUtc.Value,
            amountTaken,
            note,
            source);

        AddDomainEvent(new DoseTakenDomainEvent(Id, MedicationId, UserId, ResolvedAtUtc.Value, amountTaken));
        return Result.Success();
    }

    public Result MarkSkipped(string resolvedBy = "self")
    {
        if (Status == DoseStatus.Taken)
            return Result.Failure(Error.Conflict("Dose.AlreadyTaken", "Cannot skip a dose that was already taken."));

        Status = DoseStatus.Skipped;
        ResolvedAtUtc = DateTime.UtcNow;
        ResolvedBy = resolvedBy;
        UpdatedAtUtc = DateTime.UtcNow;
        return Result.Success();
    }

    public void MarkMissed(string medicationName, bool isCritical)
    {
        if (Status == DoseStatus.Pending || Status == DoseStatus.Snoozed)
        {
            Status = DoseStatus.Missed;
            ResolvedAtUtc = DateTime.UtcNow;
            ResolvedBy = "system_timeout";
            UpdatedAtUtc = DateTime.UtcNow;

            if (isCritical)
            {
                AddDomainEvent(new CriticalDoseMissedDomainEvent(Id, MedicationId, UserId, medicationName, ScheduledAtUtc));
            }
        }
    }

    public void Snooze(int minutes)
    {
        Status = DoseStatus.Snoozed;
        ScheduledAtUtc = ScheduledAtUtc.AddMinutes(minutes);
        UpdatedAtUtc = DateTime.UtcNow;
    }
}
