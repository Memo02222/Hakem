import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class SettingsRepository {
  static const String _boxName = 'settings_box';

  Future<void> init() async {
    await Hive.openBox(_boxName);
  }

  Box get _box => Hive.box(_boxName);

  // --- Theme ---
  ThemeMode getThemeMode() {
    final val = _box.get('theme_mode', defaultValue: 'system');
    switch (val) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await _box.put('theme_mode', mode.name);
  }

  // --- Locale ---
  Locale getLocale() {
    final val = _box.get('locale', defaultValue: 'ar');
    return Locale(val);
  }

  Future<void> setLocale(Locale locale) async {
    await _box.put('locale', locale.languageCode);
  }

  // --- Model ---
  String getLastModel() {
    return _box.get('last_model', defaultValue: 'gemini-2.5-flash');
  }

  Future<void> setLastModel(String model) async {
    await _box.put('last_model', model);
  }
}
