import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';
import 'package:medication_reminder/core/permissions/reliability_checker.dart';
import 'package:medication_reminder/features/medication/domain/repositories/medication_repository.dart';
import 'package:medication_reminder/features/medication/presentation/bloc/medication_bloc.dart';
import 'package:medication_reminder/features/schedule/domain/repositories/dose_event_repository.dart';
import 'package:medication_reminder/features/schedule/presentation/bloc/today_schedule_bloc.dart';
import 'package:medication_reminder/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:medication_reminder/features/settings/presentation/pages/settings_screen.dart';
import 'package:medication_reminder/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockMedicationRepository extends Mock implements MedicationRepository {}

class MockDoseEventRepository extends Mock implements DoseEventRepository {}

class MockNotificationService extends Mock implements NotificationService {}

class MockReliabilityChecker extends Mock implements ReliabilityChecker {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final getIt = GetIt.instance;

  setUpAll(() {
    registerFallbackValue(DateTime.now());
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await getIt.reset();

    final mockMedRepo = MockMedicationRepository();
    final mockDoseRepo = MockDoseEventRepository();
    final mockNotifService = MockNotificationService();
    final mockReliability = MockReliabilityChecker();

    getIt
      ..registerSingleton<MedicationRepository>(mockMedRepo)
      ..registerSingleton<DoseEventRepository>(mockDoseRepo)
      ..registerSingleton<NotificationService>(mockNotifService)
      ..registerSingleton<ReliabilityChecker>(mockReliability)
      ..registerSingleton<SettingsCubit>(SettingsCubit())
      ..registerFactory<MedicationBloc>(() => MedicationBloc(mockMedRepo))
      ..registerFactory<TodayScheduleBloc>(
        () => TodayScheduleBloc(mockDoseRepo, mockMedRepo, mockNotifService),
      );

    when(mockMedRepo.getMedications).thenAnswer((_) async => const Right([]));
    when(
      () => mockDoseRepo.getEventsForDateRange(any(), any()),
    ).thenAnswer((_) async => const Right([]));
    when(mockReliability.checkStatus).thenAnswer(
      (_) async => const ReliabilityStatus(
        isNotificationEnabled: true,
        isExactAlarmAllowed: true,
        isBatteryOptimizationExempt: true,
      ),
    );
  });

  test(
    'Static Check: Ensures presentation code does not contain raw hardcoded Text() literals',
    () {
      final presentationDir = Directory('lib/features');
      final files = presentationDir
          .listSync(recursive: true)
          .whereType<File>()
          .where(
            (f) =>
                f.path.contains('/presentation/') && f.path.endsWith('.dart'),
          );

      final hardcodedRegex = RegExp(r"Text\(\s*'[A-Za-z0-9 ]+'\s*\)");
      final violations = <String>[];

      for (final file in files) {
        final lines = file.readAsLinesSync();
        for (var i = 0; i < lines.length; i++) {
          final line = lines[i];
          if (line.contains('// ignore: hardcoded_text') ||
              line.contains('//')) {
            continue;
          }
          if (hardcodedRegex.hasMatch(line)) {
            violations.add('${file.path}:${i + 1} -> ${line.trim()}');
          }
        }
      }

      expect(
        violations,
        isEmpty,
        reason:
            'Found hardcoded string literals in presentation files:\n${violations.join('\n')}',
      );
    },
  );

  testWidgets(
    'Arabic Locale Switch: Key screens contain Arabic text and RTL text direction',
    (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          locale: Locale('ar'),
          localizationsDelegates: [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: SettingsScreen(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('الإعدادات'), findsOneWidget);
      expect(find.text('اللغة'), findsOneWidget);

      final BuildContext context = tester.element(find.text('الإعدادات'));
      final directionality = Directionality.of(context);
      expect(directionality, TextDirection.rtl);
    },
  );
}
