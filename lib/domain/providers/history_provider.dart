import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/history_entry_model.dart';
import '../../data/repositories/history_repository.dart';

final historyRepositoryProvider = Provider<HistoryRepository>((ref) {
  throw UnimplementedError('Initialize in main.dart');
});

final historyProvider = StateNotifierProvider<HistoryNotifier, List<HistoryEntryModel>>((ref) {
  final repo = ref.watch(historyRepositoryProvider);
  return HistoryNotifier(repo);
});

class HistoryNotifier extends StateNotifier<List<HistoryEntryModel>> {
  final HistoryRepository _repo;

  HistoryNotifier(this._repo) : super(_repo.getAll());

  Future<void> addEntry(HistoryEntryModel entry) async {
    await _repo.save(entry);
    state = _repo.getAll(); // Refresh state
  }

  Future<void> clearAll() async {
    await _repo.clear();
    state = [];
  }

  Future<void> deleteAt(int index) async {
    await _repo.deleteAt(index);
    state = _repo.getAll();
  }
}
