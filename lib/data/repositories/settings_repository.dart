import 'package:hive_flutter/hive_flutter.dart';

class SettingsRepository {
  static const String _boxName = 'settings_box';

  Future<void> init() async {
    await Hive.openBox(_boxName);
  }

  Box get _box => Hive.box(_boxName);

  // --- Model ---
  String getLastModel() {
    return _box.get('last_model', defaultValue: 'gemini-1.5-flash');
  }

  Future<void> setLastModel(String model) async {
    await _box.put('last_model', model);
  }
}
