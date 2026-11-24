import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';
import 'package:medication_reminder/features/medication/domain/entities/medication.dart';
import 'package:medication_reminder/features/medication/domain/repositories/medication_repository.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_event.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_schedule.dart';
import 'package:medication_reminder/features/schedule/domain/repositories/dose_event_repository.dart';
import 'package:medication_reminder/features/schedule/domain/usecases/occurrence_generator.dart';
import 'package:medication_reminder/features/schedule/domain/usecases/reminder_planner.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockNotificationService extends Mock implements NotificationService {}
class MockMedicationRepository extends Mock implements MedicationRepository {}
class MockDoseEventRepository extends Mock implements DoseEventRepository {}
class MockDoseOccurrenceGenerator extends Mock implements DoseOccurrenceGenerator {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late ReminderPlanner planner;
  late MockNotificationService mockNotificationService;
  late MockMedicationRepository mockMedicationRepository;
  late MockDoseEventRepository mockDoseEventRepository;
  late MockDoseOccurrenceGenerator mockGenerator;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    mockNotificationService = MockNotificationService();
    mockMedicationRepository = MockMedicationRepository();
    mockDoseEventRepository = MockDoseEventRepository();
    mockGenerator = MockDoseOccurrenceGenerator();

    planner = ReminderPlanner(
      mockNotificationService,
      mockMedicationRepository,
      mockDoseEventRepository,
      mockGenerator,
    );
  });

  test('should construct ReminderPlanner properly', () {
    expect(planner, isNotNull);
  });

  test('plan generates and saves doses for today starting from midnight', () async {
    final now = DateTime(2026, 10, 25, 14, 30);
    final med = Medication(
      id: 'med_1',
      name: 'Panadol',
      form: 'Tablet',
      strength: '500mg',
      doseAmount: 1,
      doseUnit: 'tablet',
      startDate: DateTime(2026, 10, 25),
      createdAt: now,
      updatedAt: now,
    );
    final schedule = DoseSchedule.dailyTimes(
      timezoneId: 'UTC',
      startDate: DateTime(2026, 10, 25),
      graceMinutes: 30,
      snoozeMinutes: 10,
      repeatEveryMinutes: 5,
      maxRepeats: 3,
      timesOfDay: ['08:00', '20:00'],
    );

    when(() => mockMedicationRepository.getMedications())
        .thenAnswer((_) async => Right([med]));
    when(() => mockMedicationRepository.getScheduleForMedication('med_1'))
        .thenAnswer((_) async => Right(schedule));
    when(() => mockDoseEventRepository.getEventsForDateRange(any(), any()))
        .thenAnswer((_) async => const Right([]));
    when(() => mockDoseEventRepository.saveEvents(any()))
        .thenAnswer((_) async => const Right(unit));
    when(() => mockNotificationService.scheduleDoseNotification(
          id: any(named: 'id'),
          title: any(named: 'title'),
          body: any(named: 'body'),
          scheduledDate: any(named: 'scheduledDate'),
          channelId: any(named: 'channelId'),
          payload: any(named: 'payload'),
        )).thenAnswer((_) async {});

    // Using real generator here to test end-to-end generator+planner interaction
    final realPlanner = ReminderPlanner(
      mockNotificationService,
      mockMedicationRepository,
      mockDoseEventRepository,
      DoseOccurrenceGenerator(),
    );

    await realPlanner.plan(now);

    final captured = verify(() => mockDoseEventRepository.saveEvents(captureAny())).captured;
    expect(captured, isNotEmpty);
    final savedEvents = captured.first as List<DoseEvent>;

    // Should include 08:00 AM dose for today (2026-10-25) even though now is 14:30
    final todayDoses = savedEvents
        .where((e) =>
            e.medicationId == 'med_1' &&
            e.scheduledAt.year == 2026 &&
            e.scheduledAt.month == 10 &&
            e.scheduledAt.day == 25)
        .toList();
    expect(todayDoses.length, 2);
    expect(todayDoses.any((e) => e.localWallClock == '08:00'), isTrue);
    expect(todayDoses.any((e) => e.localWallClock == '20:00'), isTrue);

    // Notification should only be scheduled for 20:00 (since 08:00 has already passed)
    verify(() => mockNotificationService.scheduleDoseNotification(
          id: any(named: 'id'),
          title: any(named: 'title'),
          body: any(named: 'body'),
          scheduledDate: DateTime(2026, 10, 25, 20, 0),
          channelId: any(named: 'channelId'),
          payload: any(named: 'payload'),
        )).called(1);

    verifyNever(() => mockNotificationService.scheduleDoseNotification(
          id: any(named: 'id'),
          title: any(named: 'title'),
          body: any(named: 'body'),
          scheduledDate: DateTime(2026, 10, 25, 8, 0),
          channelId: any(named: 'channelId'),
          payload: any(named: 'payload'),
        ));
  });
}
