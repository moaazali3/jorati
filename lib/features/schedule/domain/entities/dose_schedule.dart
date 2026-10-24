import 'package:freezed_annotation/freezed_annotation.dart';

part 'dose_schedule.freezed.dart';
part 'dose_schedule.g.dart';

@freezed
sealed class DoseSchedule with _$DoseSchedule {
  const factory DoseSchedule.dailyTimes({
    required String timezoneId,
    required DateTime startDate,
    required int graceMinutes,
    required int snoozeMinutes,
    required int repeatEveryMinutes,
    required int maxRepeats,
    required List<String> timesOfDay,
    @Default([]) List<DateTime> additionalOccurrences,
    DateTime? endDate,
    int? totalDoses,
  }) = DailyTimes;

  const factory DoseSchedule.specificWeekdays({
    required String timezoneId,
    required DateTime startDate,
    required int graceMinutes,
    required int snoozeMinutes,
    required int repeatEveryMinutes,
    required int maxRepeats,
    required List<int> weekdays,
    required List<String> timesOfDay,
    @Default([]) List<DateTime> additionalOccurrences,
    DateTime? endDate,
    int? totalDoses,
  }) = SpecificWeekdays;

  const factory DoseSchedule.everyXHours({
    required String timezoneId,
    required DateTime startDate,
    required int graceMinutes,
    required int snoozeMinutes,
    required int repeatEveryMinutes,
    required int maxRepeats,
    required int hours,
    @Default([]) List<DateTime> additionalOccurrences,
    DateTime? endDate,
    int? totalDoses,
  }) = EveryXHours;

  const factory DoseSchedule.everyXDays({
    required String timezoneId,
    required DateTime startDate,
    required int graceMinutes,
    required int snoozeMinutes,
    required int repeatEveryMinutes,
    required int maxRepeats,
    required int days,
    required List<String> timesOfDay,
    @Default([]) List<DateTime> additionalOccurrences,
    DateTime? endDate,
    int? totalDoses,
  }) = EveryXDays;

  const factory DoseSchedule.cyclePattern({
    required String timezoneId,
    required DateTime startDate,
    required int graceMinutes,
    required int snoozeMinutes,
    required int repeatEveryMinutes,
    required int maxRepeats,
    required int daysOn,
    required int daysOff,
    required List<String> timesOfDay,
    @Default([]) List<DateTime> additionalOccurrences,
    DateTime? endDate,
    int? totalDoses,
  }) = CyclePattern;

  const factory DoseSchedule.asNeeded({
    required String timezoneId,
    required DateTime startDate,
    required int graceMinutes,
    required int snoozeMinutes,
    required int repeatEveryMinutes,
    required int maxRepeats,
    required int minHoursBetweenDoses,
    @Default([]) List<DateTime> additionalOccurrences,
    DateTime? endDate,
    int? totalDoses,
  }) = AsNeeded;

  const factory DoseSchedule.selectedDates({
    required String timezoneId,
    required DateTime startDate,
    required int graceMinutes,
    required int snoozeMinutes,
    required int repeatEveryMinutes,
    required int maxRepeats,
    required List<DateTime> occurrences,
    DateTime? endDate,
    int? totalDoses,
  }) = SelectedDates;

  factory DoseSchedule.fromJson(Map<String, dynamic> json) =>
      _$DoseScheduleFromJson(json);
}
