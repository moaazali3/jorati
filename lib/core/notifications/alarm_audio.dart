import 'package:flutter/services.dart';

class AlarmAudio {
  AlarmAudio._();

  static const MethodChannel _channel = MethodChannel(
    'com.example.medication_reminder/alarm_audio',
  );

  static Future<Map<String, String>?> pickAlarmSound({
    String? currentUri,
  }) async {
    try {
      final result = await _channel.invokeMapMethod<String, String>(
        'pickAlarmSound',
        currentUri == null ? null : <String, String>{'uri': currentUri},
      );
      if (result == null) return null;
      final uri = result['uri'];
      final title = result['title'];
      if (uri == null || title == null) return null;
      return <String, String>{'uri': uri, 'title': title};
    } on MissingPluginException {
      return null;
    }
  }

  static Future<void> play({String? soundUri}) async {
    try {
      await _channel.invokeMethod<void>(
        'play',
        soundUri == null ? null : <String, String>{'uri': soundUri},
      );
    } on MissingPluginException {
      // The alarm page can still be used on platforms without native alarm audio.
    } on PlatformException {
      // A missing device alarm sound must not block dose actions.
    }
  }

  static Future<void> stop() async {
    try {
      await _channel.invokeMethod<void>('stop');
    } on MissingPluginException {
      // No native alarm audio is active on this platform.
    } on PlatformException {
      // Stopping audio is best-effort during route disposal.
    }
  }
}
