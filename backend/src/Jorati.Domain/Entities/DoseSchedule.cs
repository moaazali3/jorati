using Jorati.Domain.Common;
using Jorati.Domain.Enums;

namespace Jorati.Domain.Entities;

public class DoseSchedule : BaseEntity<Guid>
{
    public Guid MedicationId { get; private set; }
    public ScheduleType ScheduleType { get; private set; }
    public string TimezoneId { get; private set; } = "Africa/Cairo";
    public DateTime StartDate { get; private set; }
    public DateTime? EndDate { get; private set; }
    public int? TotalDoses { get; private set; }
    public int GraceMinutes { get; private set; } = 30;
    public int SnoozeMinutes { get; private set; } = 10;
    public int RepeatEveryMinutes { get; private set; } = 5;
    public int MaxRepeats { get; private set; } = 3;

    public string? TimesOfDayJson { get; private set; }
    public string? CustomDatesJson { get; private set; }
    public string? WeekdaysJson { get; private set; }
    public int? Hours { get; private set; }
    public int? Days { get; private set; }
    public int? DaysOn { get; private set; }
    public int? DaysOff { get; private set; }
    public int? MinHoursBetweenDoses { get; private set; }

    private DoseSchedule() : base() { }

    public static DoseSchedule Create(
        Guid id,
        Guid medicationId,
        ScheduleType scheduleType,
        string timezoneId,
        DateTime startDate,
        DateTime? endDate,
        int? totalDoses,
        int graceMinutes,
        int snoozeMinutes,
        int repeatEveryMinutes,
        int maxRepeats,
        string? timesOfDayJson = null,
        string? customDatesJson = null,
        string? weekdaysJson = null,
        int? hours = null,
        int? days = null,
        int? daysOn = null,
        int? daysOff = null,
        int? minHoursBetweenDoses = null)
    {
        return new DoseSchedule
        {
            Id = id == Guid.Empty ? Guid.NewGuid() : id,
            MedicationId = medicationId,
            ScheduleType = scheduleType,
            TimezoneId = string.IsNullOrWhiteSpace(timezoneId) ? "Africa/Cairo" : timezoneId,
            StartDate = startDate,
            EndDate = endDate,
            TotalDoses = totalDoses,
            GraceMinutes = graceMinutes > 0 ? graceMinutes : 30,
            SnoozeMinutes = snoozeMinutes > 0 ? snoozeMinutes : 10,
            RepeatEveryMinutes = repeatEveryMinutes > 0 ? repeatEveryMinutes : 5,
            MaxRepeats = maxRepeats >= 0 ? maxRepeats : 3,
            TimesOfDayJson = timesOfDayJson,
            CustomDatesJson = customDatesJson,
            WeekdaysJson = weekdaysJson,
            Hours = hours,
            Days = days,
            DaysOn = daysOn,
            DaysOff = daysOff,
            MinHoursBetweenDoses = minHoursBetweenDoses,
            CreatedAtUtc = DateTime.UtcNow
        };
    }
}
