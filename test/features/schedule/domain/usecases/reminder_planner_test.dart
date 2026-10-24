import 'package:flutter_test/flutter_test.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';
import 'package:medication_reminder/features/medication/domain/repositories/medication_repository.dart';
import 'package:medication_reminder/features/schedule/domain/repositories/dose_event_repository.dart';
import 'package:medication_reminder/features/schedule/domain/usecases/occurrence_generator.dart';
import 'package:medication_reminder/features/schedule/domain/usecases/reminder_planner.dart';
import 'package:mocktail/mocktail.dart';

class MockNotificationService extends Mock implements NotificationService {}
class MockMedicationRepository extends Mock implements MedicationRepository {}
class MockDoseEventRepository extends Mock implements DoseEventRepository {}
class MockDoseOccurrenceGenerator extends Mock implements DoseOccurrenceGenerator {}

void main() {
  late ReminderPlanner planner;
  late MockNotificationService mockNotificationService;
  late MockMedicationRepository mockMedicationRepository;
  late MockDoseEventRepository mockDoseEventRepository;
  late MockDoseOccurrenceGenerator mockGenerator;

  setUp(() {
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
}
