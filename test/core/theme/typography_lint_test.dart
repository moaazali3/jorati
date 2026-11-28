import 'dart:io';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('No raw fontSize literals allowed outside lib/app/theme.dart', () {
    final libDir = Directory('lib');
    expect(libDir.existsSync(), isTrue, reason: 'lib directory must exist');

    final dartFiles = libDir
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'));

    final violations = <String>[];
    final fontSizeRegex = RegExp(r'\bfontSize\s*:');

    for (final file in dartFiles) {
      // Normalize path for cross-platform checking
      final normalizedPath = file.path.replaceAll(r'\', '/');
      if (normalizedPath.endsWith('lib/app/theme.dart') ||
          normalizedPath.contains('pdf_report_generator.dart')) {
        continue;
      }

      final lines = file.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i];
        if (fontSizeRegex.hasMatch(line)) {
          // Check if it is a commented line
          final trimmed = line.trim();
          if (trimmed.startsWith('//') || trimmed.startsWith('/*')) {
            continue;
          }
          violations.add('${file.path}:${i + 1}: $trimmed');
        }
      }
    }

    expect(
      violations,
      isEmpty,
      reason:
          'Typography scale must use Theme.of(context).textTheme instead of raw fontSize literals.\n'
          'Found violations in:\n${violations.join('\n')}',
    );
  });
}
