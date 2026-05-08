import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repositories/settings_repository.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  throw UnimplementedError('Initialize in main.dart');
});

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
