namespace Jorati.Domain.Enums;

public enum MedicationForm
{
    Tablet,
    Capsule,
    Liquid,
    Drops,
    Injection,
    Inhaler,
    Topical,
    Patch,
    Other
}

public enum ScheduleType
{
    DailyTimes,
    SpecificWeekdays,
    IntervalHours,
    IntervalDays,
    CycleDays,
    AsNeeded,
    CustomDates
}

public enum DoseStatus
{
    Pending,
    Taken,
    Skipped,
    Missed,
    Snoozed
}

public enum CaregiverRole
{
    ReadOnly,
    Manager
}

public enum InviteStatus
{
    Pending,
    Accepted,
    Expired,
    Revoked
}

public enum SyncOperation
{
    Insert,
    Update,
    Delete
}
