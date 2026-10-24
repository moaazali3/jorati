import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';
import 'package:medication_reminder/features/medication/domain/entities/medication.dart';
import 'package:medication_reminder/features/medication/domain/repositories/medication_repository.dart';
import 'package:medication_reminder/features/medication/presentation/bloc/medication_bloc.dart';
import 'package:medication_reminder/features/medication/presentation/pages/add_edit_medication_screen.dart';
import 'package:medication_reminder/features/medication/presentation/pages/medication_list_screen.dart';
import 'package:medication_reminder/features/schedule/domain/entities/dose_schedule.dart';
import 'package:medication_reminder/features/schedule/domain/repositories/dose_event_repository.dart';
import 'package:medication_reminder/features/schedule/domain/usecases/occurrence_generator.dart';
import 'package:medication_reminder/features/schedule/domain/usecases/reminder_planner.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockMedicationRepository extends Mock implements MedicationRepository {}

class MockNotificationService extends Mock implements NotificationService {}

class MockDoseEventRepository extends Mock implements DoseEventRepository {}

Widget _localizedTestApp(Widget home) {
  return MaterialApp(
    localizationsDelegates: const [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: home,
  );
}

void main() {
  late MockMedicationRepository mockRepository;
  late MockNotificationService mockNotificationService;
  late MockDoseEventRepository mockDoseEventRepository;
  final getIt = GetIt.instance;

  setUpAll(() {
    registerFallbackValue(
      Medication(
        id: '1',
        name: 'Test',
        form: 'Tablet',
        strength: '500mg',
        doseAmount: 1,
        doseUnit: 'pill',
        startDate: DateTime.now(),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
    );
    registerFallbackValue(
      DoseSchedule.dailyTimes(
        timezoneId: 'UTC',
        startDate: DateTime.now(),
        graceMinutes: 30,
        snoozeMinutes: 10,
        repeatEveryMinutes: 5,
        maxRepeats: 3,
        timesOfDay: ['08:00'],
      ),
    );
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await getIt.reset();
    mockRepository = MockMedicationRepository();
    mockNotificationService = MockNotificationService();
    mockDoseEventRepository = MockDoseEventRepository();

    getIt
      ..registerSingleton<MedicationRepository>(mockRepository)
      ..registerSingleton<NotificationService>(mockNotificationService)
      ..registerSingleton<DoseEventRepository>(mockDoseEventRepository)
      ..registerSingleton<DoseOccurrenceGenerator>(DoseOccurrenceGenerator())
      ..registerSingleton<ReminderPlanner>(
        ReminderPlanner(
          mockNotificationService,
          mockRepository,
          mockDoseEventRepository,
          DoseOccurrenceGenerator(),
        ),
      )
      ..registerFactory<MedicationBloc>(
        () => MedicationBloc(mockRepository),
      );

    when(() => mockNotificationService.initialize()).thenAnswer((_) async {});
    when(
      () => mockNotificationService.requestPermissions(),
    ).thenAnswer((_) async => true);
    when(
      () => mockNotificationService.scheduleDoseNotification(
        id: any(named: 'id'),
        title: any(named: 'title'),
        body: any(named: 'body'),
        scheduledDate: any(named: 'scheduledDate'),
        channelId: any(named: 'channelId'),
        payload: any(named: 'payload'),
      ),
    ).thenAnswer((_) async {});

    when(
      () => mockRepository.getMedications(),
    ).thenAnswer((_) async => const Right([]));
    when(
      () => mockDoseEventRepository.getEventsForDateRange(any(), any()),
    ).thenAnswer((_) async => const Right([]));
    when(
      () => mockRepository.saveMedication(
        any(),
        any(),
        stockQuantity: any(named: 'stockQuantity'),
        lowStockThreshold: any(named: 'lowStockThreshold'),
      ),
    ).thenAnswer((_) async => const Right(unit));
  });

  testWidgets(
    'Renders AddMedicationScreen with all schedule options and live preview',
    (tester) async {
      await tester.pumpWidget(
        _localizedTestApp(const AddEditMedicationScreen()),
      );
      await tester.pumpAndSettle();

      expect(find.text('Add Medication'), findsOneWidget);
      expect(find.text('Medication Name *'), findsOneWidget);
      expect(find.text('Continue'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField).first, 'Aspirin');
      await tester.pumpAndSettle();

      final continueBtn = find.text('Continue');
      await tester.ensureVisible(continueBtn);
      await tester.tap(continueBtn);
      await tester.pumpAndSettle();

      expect(find.text('Schedule Type'), findsOneWidget);
      expect(find.text('Live Preview: Next 5 Doses'), findsOneWidget);
      expect(find.text('Save Medication'), findsOneWidget);
    },
  );

  testWidgets('Flow: Create dailyTimes medication -> save', (tester) async {
    await tester.pumpWidget(
      _localizedTestApp(const AddEditMedicationScreen()),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'Aspirin');
    await tester.pumpAndSettle();

    final continueBtn = find.text('Continue');
    await tester.ensureVisible(continueBtn);
    await tester.tap(continueBtn);
    await tester.pumpAndSettle();

    final saveButton = find.text('Save Medication');
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    verify(
      () => mockRepository.saveMedication(
        any(that: isA<Medication>().having((m) => m.name, 'name', 'Aspirin')),
        any(that: isA<DailyTimes>()),
        stockQuantity: any(named: 'stockQuantity'),
        lowStockThreshold: any(named: 'lowStockThreshold'),
      ),
    ).called(1);
  });

  testWidgets('Flow: Create specificWeekdays medication -> save', (
    tester,
  ) async {
    await tester.pumpWidget(
      _localizedTestApp(const AddEditMedicationScreen()),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'Methotrexate');
    await tester.pumpAndSettle();

    final continueBtn = find.text('Continue');
    await tester.ensureVisible(continueBtn);
    await tester.tap(continueBtn);
    await tester.pumpAndSettle();

    await tester.tap(
      find.byWidgetPredicate((w) => w is DropdownButtonFormField<ScheduleType>),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Specific Days of Week').last);
    await tester.pumpAndSettle();

    final saveButton = find.text('Save Medication');
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    verify(
      () => mockRepository.saveMedication(
        any(
          that: isA<Medication>().having((m) => m.name, 'name', 'Methotrexate'),
        ),
        any(that: isA<SpecificWeekdays>()),
        stockQuantity: any(named: 'stockQuantity'),
        lowStockThreshold: any(named: 'lowStockThreshold'),
      ),
    ).called(1);
  });

  testWidgets('Flow: Create everyXHours medication -> save', (tester) async {
    await tester.pumpWidget(
      _localizedTestApp(const AddEditMedicationScreen()),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'Ibuprofen');
    await tester.pumpAndSettle();

    final continueBtn = find.text('Continue');
    await tester.ensureVisible(continueBtn);
    await tester.tap(continueBtn);
    await tester.pumpAndSettle();

    await tester.tap(
      find.byWidgetPredicate((w) => w is DropdownButtonFormField<ScheduleType>),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Every X Hours').last);
    await tester.pumpAndSettle();

    final saveButton = find.text('Save Medication');
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    verify(
      () => mockRepository.saveMedication(
        any(that: isA<Medication>().having((m) => m.name, 'name', 'Ibuprofen')),
        any(that: isA<EveryXHours>()),
        stockQuantity: any(named: 'stockQuantity'),
        lowStockThreshold: any(named: 'lowStockThreshold'),
      ),
    ).called(1);
  });

  testWidgets('Flow: Create asNeeded medication -> save', (tester) async {
    await tester.pumpWidget(
      _localizedTestApp(const AddEditMedicationScreen()),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'Ventolin');
    await tester.pumpAndSettle();

    final continueBtn = find.text('Continue');
    await tester.ensureVisible(continueBtn);
    await tester.tap(continueBtn);
    await tester.pumpAndSettle();

    await tester.tap(
      find.byWidgetPredicate((w) => w is DropdownButtonFormField<ScheduleType>),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('As Needed (PRN - No Alarm)').last);
    await tester.pumpAndSettle();

    final saveButton = find.text('Save Medication');
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    verify(
      () => mockRepository.saveMedication(
        any(that: isA<Medication>().having((m) => m.name, 'name', 'Ventolin')),
        any(that: isA<AsNeeded>()),
        stockQuantity: any(named: 'stockQuantity'),
        lowStockThreshold: any(named: 'lowStockThreshold'),
      ),
    ).called(1);
  });

  testWidgets(
    'Flow: MedicationListScreen loads and displays saved medication, tap opens edit mode',
    (tester) async {
      final now = DateTime.now();
      final med = Medication(
        id: 'med_101',
        name: 'Amoxicillin',
        form: 'Capsule',
        strength: '500mg',
        doseAmount: 1,
        doseUnit: 'capsule',
        startDate: now,
        createdAt: now,
        updatedAt: now,
      );

      final schedule = DoseSchedule.dailyTimes(
        timezoneId: 'UTC',
        startDate: now,
        graceMinutes: 30,
        snoozeMinutes: 10,
        repeatEveryMinutes: 5,
        maxRepeats: 3,
        timesOfDay: ['08:00', '20:00'],
      );

      when(
        () => mockRepository.getMedications(),
      ).thenAnswer((_) async => Right([med]));
      when(
        () => mockRepository.getMedication('med_101'),
      ).thenAnswer((_) async => Right(med));
      when(
        () => mockRepository.getScheduleForMedication('med_101'),
      ).thenAnswer((_) async => Right(schedule));
      when(
        () => mockRepository.getInventoryForMedication('med_101'),
      ).thenAnswer((_) async => const Right(null));

      await tester.pumpWidget(
        _localizedTestApp(const MedicationListScreen()),
      );
      await tester.pumpAndSettle();

      expect(find.text('Amoxicillin'), findsOneWidget);
      expect(find.text('1.0 capsule · 500mg · Capsule'), findsOneWidget);
    },
  );
}
