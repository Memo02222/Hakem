import 'package:hive_flutter/hive_flutter.dart';
import '../models/history_entry_model.dart';

class HistoryRepository {
  static const String _boxName = 'history_box';
  static const int _maxEntries = 30;

  Future<void> init() async {
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(HistoryEntryAdapter());
    }
    await Hive.openBox<HistoryEntryModel>(_boxName);
  }

  Box<HistoryEntryModel> get _box => Hive.box<HistoryEntryModel>(_boxName);

  List<HistoryEntryModel> getAll() {
    return _box.values.toList().reversed.toList();
  }

  Future<void> save(HistoryEntryModel entry) async {
    await _box.add(entry);
    if (_box.length > _maxEntries) {
      // Keep only the most recent entries
      final keysToDelete = _box.keys.take(_box.length - _maxEntries);
      await _box.deleteAll(keysToDelete);
    }
  }

  Future<void> clear() async {
    await _box.clear();
  }

  Future<void> deleteAt(int index) async {
    // Note: since getAll() reverses the list, the index from UI is reversed
    final keys = _box.keys.toList().reversed.toList();
    if (index >= 0 && index < keys.length) {
      await _box.delete(keys[index]);
    }
  }
}
