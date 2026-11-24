import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:medication_reminder/features/splash/presentation/pages/splash_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('SplashScreen renders animated JoratiLoadingLogo without white container and navigates', (tester) async {
    final router = GoRouter(
      initialLocation: '/splash',
      routes: [
        GoRoute(
          path: '/splash',
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: '/onboarding',
          builder: (context, state) => const Scaffold(body: Text('OnboardingScreen')),
        ),
        GoRoute(
          path: '/home',
          builder: (context, state) => const Scaffold(body: Text('HomeScreen')),
        ),
      ],
    );

    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
      ),
    );

    // Initial frame: SplashScreen and JoratiLoadingLogo are present
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.byType(JoratiLoadingLogo), findsOneWidget);
    expect(find.text('جرعتي'), findsOneWidget);

    // Verify no white circle container is wrapped around the logo
    final containerWithWhiteCircle = find.byWidgetPredicate((widget) {
      if (widget is Container && widget.decoration is BoxDecoration) {
        final box = widget.decoration! as BoxDecoration;
        return box.shape == BoxShape.circle && box.color == Colors.white;
      }
      return false;
    });
    expect(containerWithWhiteCircle, findsNothing);

    // Advance past splash delay
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pumpAndSettle();

    // Navigated to onboarding since onboarding_completed is false
    expect(find.text('OnboardingScreen'), findsOneWidget);
  });
}
