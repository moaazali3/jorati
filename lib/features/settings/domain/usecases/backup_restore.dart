// ignore_for_file: deprecated_member_use // Using share_plus API compatibility

import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class BackupRestoreService {
  static Future<void> exportBackupJson(Map<String, dynamic> data) async {
    final jsonString = const JsonEncoder.withIndent('  ').convert(data);
    final tempDir = await getTemporaryDirectory();
    final file = File('${tempDir.path}/medication_backup.json');
    await file.writeAsString(jsonString);

    await Share.shareXFiles(
      [XFile(file.path)],
      text: 'Medication Reminder Backup JSON',
    );
  }

  static Map<String, dynamic>? parseBackupJson(String jsonContent) {
    try {
      final decoded = jsonDecode(jsonContent);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
    } on Exception catch (_) {
      return null;
    }
    return null;
  }
}
