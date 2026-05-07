import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/settings_repository.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  throw UnimplementedError('Initialize in main.dart');
});

// --- Theme Provider ---
final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  final repo = ref.watch(settingsRepositoryProvider);
  return ThemeModeNotifier(repo);
});

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  final SettingsRepository _repo;

  ThemeModeNotifier(this._repo) : super(_repo.getThemeMode());

  Future<void> toggleTheme() async {
    final newMode = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    state = newMode;
    await _repo.setThemeMode(newMode);
  }
}

// --- Locale Provider ---
final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  final repo = ref.watch(settingsRepositoryProvider);
  return LocaleNotifier(repo);
});

class LocaleNotifier extends StateNotifier<Locale> {
  final SettingsRepository _repo;

  LocaleNotifier(this._repo) : super(_repo.getLocale());

  Future<void> setLocale(Locale locale) async {
    state = locale;
    await _repo.setLocale(locale);
  }

  Future<void> toggleLocale() async {
    final newLocale = state.languageCode == 'ar' ? const Locale('en') : const Locale('ar');
    await setLocale(newLocale);
  }
}

// --- Selected Model Provider ---
final selectedModelProvider = StateNotifierProvider<ModelNotifier, String>((ref) {
  final repo = ref.watch(settingsRepositoryProvider);
  return ModelNotifier(repo);
});

class ModelNotifier extends StateNotifier<String> {
  final SettingsRepository _repo;

  ModelNotifier(this._repo) : super(_repo.getLastModel());

  Future<void> setModel(String model) async {
    state = model;
    await _repo.setLastModel(model);
  }
}
