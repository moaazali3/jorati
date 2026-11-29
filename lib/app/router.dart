import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:medication_reminder/app/shell_scaffold.dart';
import 'package:medication_reminder/features/adherence/presentation/pages/adherence_screen.dart';
import 'package:medication_reminder/features/alarm/presentation/pages/alarm_screen.dart';
import 'package:medication_reminder/features/auth/presentation/pages/auth_screen.dart';
import 'package:medication_reminder/features/caregivers/presentation/pages/caregivers_screen.dart';
import 'package:medication_reminder/features/home/presentation/pages/today_dashboard_screen.dart';
import 'package:medication_reminder/features/inventory/presentation/pages/inventory_screen.dart';
import 'package:medication_reminder/features/medication/presentation/pages/add_edit_medication_screen.dart';
import 'package:medication_reminder/features/medication/presentation/pages/medication_list_screen.dart';
import 'package:medication_reminder/features/onboarding/presentation/pages/onboarding_screen.dart';
import 'package:medication_reminder/features/schedule/presentation/pages/today_timeline_screen.dart';
import 'package:medication_reminder/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:medication_reminder/features/settings/presentation/pages/settings_screen.dart';
import 'package:medication_reminder/features/splash/presentation/pages/splash_screen.dart';

GoRouter? _router;

GoRouter get router => _router ??= _createRouter('/splash');

void prepareRouter(String initialLocation) {
  _router ??= _createRouter(initialLocation);
}

void openAlarmRoute(String eventId) {
  router.go('/alarm?eventId=${Uri.encodeQueryComponent(eventId)}');
}

GoRouter _createRouter(String initialLocation) => GoRouter(
  initialLocation: initialLocation,
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingScreen(),
    ),
    GoRoute(
      path: '/auth',
      builder: (context, state) => AuthScreen(
        initialRegister: state.uri.queryParameters['mode'] == 'register',
      ),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const AuthScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const AuthScreen(initialRegister: true),
    ),
    GoRoute(
      path: '/alarm',
      builder: (context, state) => AlarmScreen(
        eventId: state.uri.queryParameters['eventId'] ?? '',
      ),
    ),
    GoRoute(
      path: '/medications/add',
      builder: (context, state) => const AddEditMedicationScreen(),
    ),
    GoRoute(
      path: '/medications/edit/:medicationId',
      builder: (context, state) => AddEditMedicationScreen(
        medicationId: state.pathParameters['medicationId'],
      ),
    ),
    GoRoute(
      path: '/adherence',
      builder: (context, state) => const AdherenceScreen(),
    ),
    GoRoute(
      path: '/sync',
      builder: (context, state) => const CaregiversScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) {
        return BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, settingsState) {
            final isCaregiver = settingsState.userRole == AppUserRole.caregiver;
            final location = state.uri.toString();

            if (isCaregiver) {
              final caregiverIndex = location.startsWith('/settings') ? 1 : 0;
              return ShellScaffold(
                isCaregiverMode: true,
                currentIndex: caregiverIndex,
                onTapTab: (newIndex) {
                  if (newIndex == 1) {
                    context.go('/settings');
                  } else {
                    context.go('/caregivers');
                  }
                },
                child: child,
              );
            }

            var index = 0;
            if (location.startsWith('/schedule')) {
              index = 1;
            } else if (location.startsWith('/medications') ||
                location.startsWith('/inventory')) {
              index = 2;
            } else if (location.startsWith('/caregivers') ||
                location.startsWith('/settings')) {
              index = 3;
            }
            return ShellScaffold(
              currentIndex: index,
              onTapTab: (newIndex) {
                switch (newIndex) {
                  case 0:
                    context.go('/home');
                  case 1:
                    context.go('/schedule');
                  case 2:
                    context.go('/medications');
                  case 3:
                    context.go('/caregivers');
                }
              },
              child: child,
            );
          },
        );
      },
      routes: [
        GoRoute(
          path: '/home',
          builder: (context, state) => const TodayDashboardScreen(),
        ),
        GoRoute(
          path: '/medications',
          builder: (context, state) => const MedicationListScreen(),
        ),
        GoRoute(
          path: '/inventory',
          builder: (context, state) => const InventoryScreen(),
        ),
        GoRoute(
          path: '/schedule',
          builder: (context, state) => const TodayTimelineScreen(),
        ),
        GoRoute(
          path: '/caregivers',
          builder: (context, state) => const CaregiversScreen(),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsScreen(),
        ),
      ],
    ),
  ],
);
