import 'package:injectable/injectable.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_schedule.dart';

@injectable
class DoseOccurrenceGenerator {
  List<DateTime> generate(
    DoseSchedule schedule,
    DateTime windowStart,
    DateTime windowEnd,
  ) {
    final scheduleEnd = schedule.endDate == null
        ? null
        : DateTime(
            schedule.endDate!.year,
            schedule.endDate!.month,
            schedule.endDate!.day,
            23,
            59,
            59,
            999,
            999,
          );
    if (scheduleEnd != null && windowStart.isAfter(scheduleEnd)) {
      return [];
    }
    if (windowEnd.isBefore(schedule.startDate)) {
      return [];
    }

    final effectiveStart = windowStart.isBefore(schedule.startDate)
        ? schedule.startDate
        : windowStart;
    final effectiveEnd = scheduleEnd != null && windowEnd.isAfter(scheduleEnd)
        ? scheduleEnd
        : windowEnd;

    final occurrences = <DateTime>[];

    schedule.map(
      dailyTimes: (s) {
        final times = s.timesOfDay.map(_parseTime).toList();
        var currentDay = DateTime(
          effectiveStart.year,
          effectiveStart.month,
          effectiveStart.day,
        );
        while (!currentDay.isAfter(effectiveEnd)) {
          for (final time in times) {
            final occurrence = DateTime(
              currentDay.year,
              currentDay.month,
              currentDay.day,
              time.hour,
              time.minute,
            );
            if (occurrence.isAfter(effectiveStart) ||
                occurrence.isAtSameMomentAs(effectiveStart)) {
              if (occurrence.isBefore(effectiveEnd) ||
                  occurrence.isAtSameMomentAs(effectiveEnd)) {
                if (occurrence.isAfter(s.startDate) ||
                    occurrence.isAtSameMomentAs(s.startDate)) {
                  occurrences.add(occurrence);
                }
              }
            }
          }
          currentDay = currentDay.add(const Duration(days: 1));
        }
      },
      specificWeekdays: (s) {
        final times = s.timesOfDay.map(_parseTime).toList();
        var currentDay = DateTime(
          effectiveStart.year,
          effectiveStart.month,
          effectiveStart.day,
        );
        while (!currentDay.isAfter(effectiveEnd)) {
          if (s.weekdays.contains(currentDay.weekday)) {
            for (final time in times) {
              final occurrence = DateTime(
                currentDay.year,
                currentDay.month,
                currentDay.day,
                time.hour,
                time.minute,
              );
              if (occurrence.isAfter(effectiveStart) ||
                  occurrence.isAtSameMomentAs(effectiveStart)) {
                if (occurrence.isBefore(effectiveEnd) ||
                    occurrence.isAtSameMomentAs(effectiveEnd)) {
                  if (occurrence.isAfter(s.startDate) ||
                      occurrence.isAtSameMomentAs(s.startDate)) {
                    occurrences.add(occurrence);
                  }
                }
              }
            }
          }
          currentDay = currentDay.add(const Duration(days: 1));
        }
      },
      everyXHours: (s) {
        var current = s.startDate;
        while (!current.isAfter(effectiveEnd)) {
          if (current.isAfter(effectiveStart) ||
              current.isAtSameMomentAs(effectiveStart)) {
            occurrences.add(current);
          }
          current = current.add(Duration(hours: s.hours));
        }
      },
      everyXDays: (s) {
        final times = s.timesOfDay.map(_parseTime).toList();
        final startDay = DateTime(
          s.startDate.year,
          s.startDate.month,
          s.startDate.day,
        );
        var currentDay = startDay;

        while (!currentDay.isAfter(effectiveEnd)) {
          if (currentDay.isAfter(effectiveStart) ||
              currentDay.isAtSameMomentAs(
                DateTime(
                  effectiveStart.year,
                  effectiveStart.month,
                  effectiveStart.day,
                ),
              )) {
            for (final time in times) {
              final occurrence = DateTime(
                currentDay.year,
                currentDay.month,
                currentDay.day,
                time.hour,
                time.minute,
              );
              if (occurrence.isAfter(effectiveStart) ||
                  occurrence.isAtSameMomentAs(effectiveStart)) {
                if (occurrence.isBefore(effectiveEnd) ||
                    occurrence.isAtSameMomentAs(effectiveEnd)) {
                  if (occurrence.isAfter(s.startDate) ||
                      occurrence.isAtSameMomentAs(s.startDate)) {
                    occurrences.add(occurrence);
                  }
                }
              }
            }
          }
          currentDay = currentDay.add(Duration(days: s.days));
        }
      },
      cyclePattern: (s) {
        final times = s.timesOfDay.map(_parseTime).toList();
        final startDay = DateTime(
          s.startDate.year,
          s.startDate.month,
          s.startDate.day,
        );
        var currentDay = startDay;

        while (!currentDay.isAfter(effectiveEnd)) {
          final diff = currentDay.difference(startDay).inDays;
          final cycleLength = s.daysOn + s.daysOff;
          final dayInCycle = diff % cycleLength;

          if (dayInCycle < s.daysOn) {
            for (final time in times) {
              final occurrence = DateTime(
                currentDay.year,
                currentDay.month,
                currentDay.day,
                time.hour,
                time.minute,
              );
              if (occurrence.isAfter(effectiveStart) ||
                  occurrence.isAtSameMomentAs(effectiveStart)) {
                if (occurrence.isBefore(effectiveEnd) ||
                    occurrence.isAtSameMomentAs(effectiveEnd)) {
                  if (occurrence.isAfter(s.startDate) ||
                      occurrence.isAtSameMomentAs(s.startDate)) {
                    occurrences.add(occurrence);
                  }
                }
              }
            }
          }
          currentDay = currentDay.add(const Duration(days: 1));
        }
      },
      asNeeded: (_) {},
      selectedDates: (s) {
        occurrences.addAll(s.occurrences);
      },
    );

    final additionalOccurrences = schedule.map(
      dailyTimes: (s) => s.additionalOccurrences,
      specificWeekdays: (s) => s.additionalOccurrences,
      everyXHours: (s) => s.additionalOccurrences,
      everyXDays: (s) => s.additionalOccurrences,
      cyclePattern: (s) => s.additionalOccurrences,
      asNeeded: (_) => <DateTime>[],
      selectedDates: (_) => <DateTime>[],
    );

    return {
      ...occurrences.where(
        (occurrence) =>
            !occurrence.isBefore(effectiveStart) &&
            !occurrence.isAfter(effectiveEnd) &&
            !occurrence.isBefore(schedule.startDate),
      ),
      ...additionalOccurrences.where(
        (occurrence) =>
            !occurrence.isBefore(effectiveStart) &&
            !occurrence.isAfter(effectiveEnd) &&
            !occurrence.isBefore(schedule.startDate),
      ),
    }.toList()..sort();
  }

  _Time _parseTime(String timeStr) {
    final parts = timeStr.split(':');
    return _Time(int.parse(parts[0]), int.parse(parts[1]));
  }
}

class _Time {
  _Time(this.hour, this.minute);

  final int hour;
  final int minute;
}
