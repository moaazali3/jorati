import 'package:flutter_test/flutter_test.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_schedule.dart';
import 'package:medication_reminder/features/schedule/domain/usecases/occurrence_generator.dart';

void main() {
  late DoseOccurrenceGenerator generator;

  setUp(() {
    generator = DoseOccurrenceGenerator();
  });

  group('DoseOccurrenceGenerator', () {
    test('DailyTimes generates correct occurrences', () {
      final schedule = DoseSchedule.dailyTimes(
        timezoneId: 'UTC',
        startDate: DateTime(2023, 1, 1, 8),
        graceMinutes: 30,
        snoozeMinutes: 10,
        repeatEveryMinutes: 15,
        maxRepeats: 3,
        timesOfDay: ['08:00', '20:00'],
      );

      final windowStart = DateTime(2023, 1, 2);
      final windowEnd = DateTime(2023, 1, 3, 23, 59);

      final occurrences = generator.generate(schedule, windowStart, windowEnd);

      expect(occurrences.length, 4);
      expect(occurrences[0], DateTime(2023, 1, 2, 8));
      expect(occurrences[1], DateTime(2023, 1, 2, 20));
      expect(occurrences[2], DateTime(2023, 1, 3, 8));
      expect(occurrences[3], DateTime(2023, 1, 3, 20));
    });

    test('SpecificWeekdays generates correct occurrences', () {
      final schedule = DoseSchedule.specificWeekdays(
        timezoneId: 'UTC',
        startDate: DateTime(2023, 1, 2, 8), // A Monday
        graceMinutes: 30,
        snoozeMinutes: 10,
        repeatEveryMinutes: 15,
        maxRepeats: 3,
        weekdays: [DateTime.monday, DateTime.wednesday],
        timesOfDay: ['10:00'],
      );

      final windowStart = DateTime(2023);
      final windowEnd = DateTime(2023, 1, 7);

      final occurrences = generator.generate(schedule, windowStart, windowEnd);

      expect(occurrences.length, 2);
      expect(occurrences[0], DateTime(2023, 1, 2, 10)); // Monday
      expect(occurrences[1], DateTime(2023, 1, 4, 10)); // Wednesday
    });

    test('EveryXHours generates correct occurrences', () {
      final schedule = DoseSchedule.everyXHours(
        timezoneId: 'UTC',
        startDate: DateTime(2023, 1, 1, 12),
        graceMinutes: 30,
        snoozeMinutes: 10,
        repeatEveryMinutes: 15,
        maxRepeats: 3,
        hours: 6,
      );

      final windowStart = DateTime(2023, 1, 1, 12);
      final windowEnd = DateTime(2023, 1, 2);

      final occurrences = generator.generate(schedule, windowStart, windowEnd);

      expect(occurrences.length, 3);
      expect(occurrences[0], DateTime(2023, 1, 1, 12));
      expect(occurrences[1], DateTime(2023, 1, 1, 18));
      expect(occurrences[2], DateTime(2023, 1, 2));
    });

    test('EveryXDays generates correct occurrences', () {
      final schedule = DoseSchedule.everyXDays(
        timezoneId: 'UTC',
        startDate: DateTime(2023, 1, 1, 8),
        graceMinutes: 30,
        snoozeMinutes: 10,
        repeatEveryMinutes: 15,
        maxRepeats: 3,
        days: 3,
        timesOfDay: ['09:00'],
      );

      final windowStart = DateTime(2023);
      final windowEnd = DateTime(2023, 1, 8);

      final occurrences = generator.generate(schedule, windowStart, windowEnd);

      expect(occurrences.length, 3);
      expect(occurrences[0], DateTime(2023, 1, 1, 9));
      expect(occurrences[1], DateTime(2023, 1, 4, 9));
      expect(occurrences[2], DateTime(2023, 1, 7, 9));
    });

    test('CyclePattern generates correct occurrences', () {
      final schedule = DoseSchedule.cyclePattern(
        timezoneId: 'UTC',
        startDate: DateTime(2023, 1, 1, 8),
        graceMinutes: 30,
        snoozeMinutes: 10,
        repeatEveryMinutes: 15,
        maxRepeats: 3,
        daysOn: 2,
        daysOff: 2,
        timesOfDay: ['10:00'],
      );

      final windowStart = DateTime(2023);
      final windowEnd = DateTime(2023, 1, 6, 23, 59);

      final occurrences = generator.generate(schedule, windowStart, windowEnd);

      expect(occurrences.length, 4);
      expect(occurrences[0], DateTime(2023, 1, 1, 10)); // Day 1 ON
      expect(occurrences[1], DateTime(2023, 1, 2, 10)); // Day 2 ON
      // Day 3 and 4 are OFF
      expect(occurrences[2], DateTime(2023, 1, 5, 10)); // Day 5 ON
      expect(occurrences[3], DateTime(2023, 1, 6, 10)); // Day 6 ON
    });

    test('Additional occurrences are filtered and deduplicated', () {
      final schedule = DoseSchedule.dailyTimes(
        timezoneId: 'UTC',
        startDate: DateTime(2023, 1, 1, 8),
        endDate: DateTime(2023, 1, 3),
        graceMinutes: 30,
        snoozeMinutes: 10,
        repeatEveryMinutes: 15,
        maxRepeats: 3,
        timesOfDay: ['08:00'],
        additionalOccurrences: [
          DateTime(2023, 1, 1, 7),
          DateTime(2023, 1, 2, 10),
          DateTime(2023, 1, 2, 10),
          DateTime(2023, 1, 4, 10),
        ],
      );

      final occurrences = generator.generate(
        schedule,
        DateTime(2023, 1, 2, 9),
        DateTime(2023, 1, 3, 23, 59),
      );

      expect(occurrences, [
        DateTime(2023, 1, 2, 10),
        DateTime(2023, 1, 3, 8),
      ]);
    });

    test('Selected dates respect schedule dates and calculation window', () {
      final schedule = DoseSchedule.selectedDates(
        timezoneId: 'UTC',
        startDate: DateTime(2023, 1, 2, 10),
        endDate: DateTime(2023, 1, 3),
        graceMinutes: 30,
        snoozeMinutes: 10,
        repeatEveryMinutes: 15,
        maxRepeats: 3,
        occurrences: [
          DateTime(2023, 1, 1, 10),
          DateTime(2023, 1, 2, 10),
          DateTime(2023, 1, 3, 11),
          DateTime(2023, 1, 4, 10),
        ],
      );

      final occurrences = generator.generate(
        schedule,
        DateTime(2023, 1, 2, 9),
        DateTime(2023, 1, 3, 23, 59),
      );

      expect(occurrences, [
        DateTime(2023, 1, 2, 10),
        DateTime(2023, 1, 3, 11),
      ]);
    });
  });
}
