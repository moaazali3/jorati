import 'package:flutter_test/flutter_test.dart';
import 'package:medication_reminder/core/notifications/notification_service.dart';

void main() {
  group('medication reminder copy', () {
    test('uses English copy for English locale', () async {
      expect(medicationReminderTitle('Aspirin', 'en'), 'Time for Aspirin');
      final scheduledAt = DateTime(2026, 5, 15, 8, 0);
      expect(
        await medicationReminderBody(1, 'pill', 'en', scheduledAt),
        'At 08:00 · dose 1.0 pill',
      );
    });

    test('uses Arabic copy for Arabic locale', () async {
      expect(
        medicationReminderTitle('أسبرين', 'ar'),
        'موعد جرعة: أسبرين',
      );
      final scheduledAt = DateTime(2026, 5, 15, 8, 0);
      expect(
        await medicationReminderBody(1, 'قرص', 'ar', scheduledAt),
        'الساعة 08:00 · الجرعة 1.0 قرص',
      );
    });
  });
}
