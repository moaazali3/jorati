import 'package:flutter_test/flutter_test.dart';
import 'package:medication_reminder/app/app.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    configureDependencies();
  });

  testWidgets('App renders onboarding screen initially', (tester) async {
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    // Select English on initial language selection screen
    final englishButton = find.text('English');
    if (englishButton.evaluate().isNotEmpty) {
      await tester.tap(englishButton);
      await tester.pumpAndSettle();
    }

    // Select Patient role on role selection screen
    final patientRole = find.text('Patient / Personal Use');
    if (patientRole.evaluate().isNotEmpty) {
      await tester.tap(patientRole);
      await tester.pumpAndSettle();
    }

    // Skip/Continue on name prompt screen
    final continueButton = find.text('Continue');
    final skipButton = find.text('Skip');
    if (skipButton.evaluate().isNotEmpty) {
      await tester.tap(skipButton);
      await tester.pumpAndSettle();
    } else if (continueButton.evaluate().isNotEmpty) {
      await tester.tap(continueButton);
      await tester.pumpAndSettle();
    }

    expect(
      find.text('Your reminder can ring like an alarm'),
      findsOneWidget,
    );
  });
}
