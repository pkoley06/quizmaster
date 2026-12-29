import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../data/repositories/settings_repository.dart';

class SettingsNotifier extends Notifier<AppSettings> {
  @override
  AppSettings build() => ref.read(settingsRepositoryProvider).load();

  Future<void> setThemeMode(ThemeMode mode) async {
    state = AppSettings(themeMode: mode, locale: state.locale);
    await ref.read(settingsRepositoryProvider).saveThemeMode(mode);
  }

  Future<void> setLanguage(String code) async {
    state = AppSettings(themeMode: state.themeMode, locale: Locale(code));
    await ref.read(settingsRepositoryProvider).saveLanguage(code);
  }
}

final settingsProvider =
    NotifierProvider<SettingsNotifier, AppSettings>(SettingsNotifier.new);
