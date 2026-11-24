using Jorati.Domain.Common;

namespace Jorati.Domain.Events;

public sealed record DoseTakenDomainEvent(
    Guid DoseEventId,
    Guid MedicationId,
    Guid UserId,
    DateTime TakenAtUtc,
    decimal AmountTaken) : IDomainEvent
{
    public DateTime OccurredOnUtc { get; } = DateTime.UtcNow;
}

public sealed record CriticalDoseMissedDomainEvent(
    Guid DoseEventId,
    Guid MedicationId,
    Guid UserId,
    string MedicationName,
    DateTime ScheduledAtUtc) : IDomainEvent
{
    public DateTime OccurredOnUtc { get; } = DateTime.UtcNow;
}

public sealed record LowStockDomainEvent(
    Guid MedicationId,
    Guid UserId,
    string MedicationName,
    decimal CurrentQuantity,
    decimal Threshold) : IDomainEvent
{
    public DateTime OccurredOnUtc { get; } = DateTime.UtcNow;
}

public sealed record CaregiverInviteAcceptedDomainEvent(
    Guid InvitationId,
    Guid PatientId,
    Guid CaregiverId) : IDomainEvent
{
    public DateTime OccurredOnUtc { get; } = DateTime.UtcNow;
}
