import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/storage_keys.dart';

class AppSettings {
  const AppSettings({this.themeMode = ThemeMode.system, this.locale});
  final ThemeMode themeMode;

  /// null = follow the device language (falls back to English).
  final Locale? locale;
}

class SettingsRepository {
  SettingsRepository(this._prefs);
  final SharedPreferences _prefs;

  static const supportedLanguages = ['en', 'hi', 'bn'];

  AppSettings load() {
    final mode = _prefs.getString(StorageKeys.themeMode);
    final lang = _prefs.getString(StorageKeys.languageCode);
    return AppSettings(
      themeMode: ThemeMode.values.firstWhere((m) => m.name == mode,
          orElse: () => ThemeMode.system),
      locale: supportedLanguages.contains(lang) ? Locale(lang!) : null,
    );
  }

  Future<void> saveThemeMode(ThemeMode m) =>
      _prefs.setString(StorageKeys.themeMode, m.name);

  Future<void> saveLanguage(String code) =>
      _prefs.setString(StorageKeys.languageCode, code);
}
