import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppUserRole {
  patient,
  caregiver;

  static AppUserRole fromStorage(String? value) {
    return value == 'caregiver' ? AppUserRole.caregiver : AppUserRole.patient;
  }

  String get storageValue => name;
}

class SettingsState {
  const SettingsState({
    required this.locale,
    required this.themeMode,
    required this.useArabicDigits,
    required this.hideMedNameOnLockScreen,
    this.userName = '',
    this.userRole = AppUserRole.patient,
  });

  final Locale locale;
  final ThemeMode themeMode;
  final bool useArabicDigits;
  final bool hideMedNameOnLockScreen;
  final String userName;
  final AppUserRole userRole;

  SettingsState copyWith({
    Locale? locale,
    ThemeMode? themeMode,
    bool? useArabicDigits,
    bool? hideMedNameOnLockScreen,
    String? userName,
    AppUserRole? userRole,
  }) {
    return SettingsState(
      locale: locale ?? this.locale,
      themeMode: themeMode ?? this.themeMode,
      useArabicDigits: useArabicDigits ?? this.useArabicDigits,
      hideMedNameOnLockScreen:
          hideMedNameOnLockScreen ?? this.hideMedNameOnLockScreen,
      userName: userName ?? this.userName,
      userRole: userRole ?? this.userRole,
    );
  }
}

@singleton
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit()
      : super(
          const SettingsState(
            locale: Locale('ar'),
            themeMode: ThemeMode.system,
            useArabicDigits: false,
            hideMedNameOnLockScreen: false,
          ),
        ) {
    unawaited(loadSettings());
  }

  static const String _keyLanguage = 'app_language_code';
  static const String _keyThemeMode = 'app_theme_mode';
  static const String _keyArabicDigits = 'app_use_arabic_digits';
  static const String _keyHideMedName = 'app_hide_med_name';
  static const String _keyUserName = 'app_user_name';
  static const String _keyUserRole = 'app_user_role';

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final langCode = prefs.getString(_keyLanguage) ?? 'ar';
    final themeStr = prefs.getString(_keyThemeMode) ?? 'system';
    final arabicDigits = prefs.getBool(_keyArabicDigits) ?? false;
    final hideMedName = prefs.getBool(_keyHideMedName) ?? false;
    final userName = prefs.getString(_keyUserName) ?? '';
    final userRole = AppUserRole.fromStorage(prefs.getString(_keyUserRole));

    var mode = ThemeMode.system;
    if (themeStr == 'dark') mode = ThemeMode.dark;
    if (themeStr == 'light') mode = ThemeMode.light;

    emit(
      SettingsState(
        locale: Locale(langCode),
        themeMode: mode,
        useArabicDigits: arabicDigits,
        hideMedNameOnLockScreen: hideMedName,
        userName: userName,
        userRole: userRole,
      ),
    );
  }

  Future<void> setUserRole(AppUserRole role) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserRole, role.storageValue);
    emit(state.copyWith(userRole: role));
  }

  Future<void> setUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyUserName, name.trim());
    emit(state.copyWith(userName: name.trim()));
  }

  Future<void> setLanguage(String langCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyLanguage, langCode);
    emit(state.copyWith(locale: Locale(langCode)));
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    final str = mode == ThemeMode.light
        ? 'light'
        : mode == ThemeMode.dark
            ? 'dark'
            : 'system';
    await prefs.setString(_keyThemeMode, str);
    emit(state.copyWith(themeMode: mode));
  }

  Future<void> setUseArabicDigits({required bool enabled}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyArabicDigits, enabled);
    emit(state.copyWith(useArabicDigits: enabled));
  }

  Future<void> setHideMedNameOnLockScreen({required bool enabled}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyHideMedName, enabled);
    emit(state.copyWith(hideMedNameOnLockScreen: enabled));
  }

  String formatNumber(dynamic number) {
    final str = number.toString();
    if (!state.useArabicDigits || state.locale.languageCode != 'ar') {
      return str;
    }
    const western = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
    const eastern = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
    var result = str;
    for (var i = 0; i < western.length; i++) {
      result = result.replaceAll(western[i], eastern[i]);
    }
    return result;
  }
}
