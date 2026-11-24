import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Formats a 24-hour "HH:mm" wall clock string into a localized 12-hour format with AM/PM (ص / م).
String formatWallClock12h(BuildContext context, String localWallClock) {
  final parts = localWallClock.split(':');
  if (parts.length >= 2) {
    final hour = int.tryParse(parts[0]) ?? 0;
    final minute = int.tryParse(parts[1]) ?? 0;
    final now = DateTime.now();
    final dt = DateTime(now.year, now.month, now.day, hour, minute);
    final locale = Localizations.localeOf(context).toString();
    return DateFormat('h:mm a', locale).format(dt);
  }
  return localWallClock;
}

/// Formats a [DateTime] into a localized 12-hour format with AM/PM (ص / م).
String formatDateTime12h(BuildContext context, DateTime dateTime) {
  final locale = Localizations.localeOf(context).toString();
  return DateFormat('h:mm a', locale).format(dateTime.toLocal());
}

/// Formats a countdown duration into a friendly Arabic/English text:
/// e.g. "بعد 16 ساعة و 25 دقيقة" instead of "بعد 985 دقيقة".
String formatCountdownDuration(BuildContext context, Duration duration) {
  final isArabic = Localizations.localeOf(context).languageCode == 'ar';
  final totalMinutes = duration.inMinutes;

  if (totalMinutes <= 0) {
    return isArabic ? 'حان الآن' : 'Due now';
  }

  if (totalMinutes < 60) {
    return isArabic ? 'بعد $totalMinutes دقيقة' : 'in $totalMinutes min';
  }

  final hours = totalMinutes ~/ 60;
  final minutes = totalMinutes % 60;

  if (isArabic) {
    String hourStr;
    if (hours == 1) {
      hourStr = 'ساعة';
    } else if (hours == 2) {
      hourStr = 'ساعتين';
    } else if (hours >= 3 && hours <= 10) {
      hourStr = '$hours ساعات';
    } else {
      hourStr = '$hours ساعة';
    }

    if (minutes == 0) {
      return 'بعد $hourStr';
    }
    return 'بعد $hourStr و $minutes دقيقة';
  } else {
    final hourStr = hours == 1 ? '1 hr' : '$hours hrs';
    if (minutes == 0) {
      return 'in $hourStr';
    }
    return 'in $hourStr $minutes min';
  }
}
