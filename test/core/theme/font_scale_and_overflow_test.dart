import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medication_reminder/app/app.dart';
import 'package:medication_reminder/app/injection.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await getIt.reset();
    SharedPreferences.setMockInitialValues({'has_seen_onboarding': true});
    configureDependencies();
  });

  for (final scale in [1.0, 1.3, 2.0]) {
    for (final locale in [const Locale('ar'), const Locale('en')]) {
      testWidgets(
        'App renders cleanly without overflow at scale $scale in ${locale.languageCode}',
        (tester) async {
          // Set device size typical of phones (390 x 844)
          tester.view.physicalSize = const Size(390, 844);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);

          await tester.pumpWidget(
            MediaQuery(
              data: MediaQueryData(
                size: const Size(390, 844),
                textScaler: TextScaler.linear(scale),
              ),
              child: const App(),
            ),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 1600));
          await tester.pump();

          // Verify no RenderFlex overflow error occurred
          expect(tester.takeException(), isNull);
        },
      );
    }
  }
}
