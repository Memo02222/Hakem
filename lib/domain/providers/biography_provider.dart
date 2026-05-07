import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../services/gemini_service.dart';

// State classes for Biography
abstract class BiographyState {
  const BiographyState();
}

class BiographyIdle extends BiographyState {
  const BiographyIdle();
}

class BiographyLoading extends BiographyState {
  const BiographyLoading();
}

class BiographySuccess extends BiographyState {
  final String text;
  const BiographySuccess(this.text);
}

class BiographyError extends BiographyState {
  final String message;
  const BiographyError(this.message);
}

// Service Provider
final geminiServiceProvider = Provider<GeminiService>((ref) {
  return GeminiService();
});

// Biography Provider
final biographyProvider = StateNotifierProvider<BiographyNotifier, BiographyState>((ref) {
  final geminiService = ref.watch(geminiServiceProvider);
  return BiographyNotifier(geminiService);
});

class BiographyNotifier extends StateNotifier<BiographyState> {
  final GeminiService _geminiService;

  BiographyNotifier(this._geminiService) : super(const BiographyIdle());

  void reset() {
    state = const BiographyIdle();
  }

  Future<void> generateBiography(String figureName, String modelName) async {
    if (figureName.trim().isEmpty) return;
    
    state = const BiographyLoading();
    
    try {
      final result = await _geminiService.generateBiography(figureName.trim(), modelName);
      state = BiographySuccess(result);
    } catch (e) {
      state = BiographyError(e.toString().replaceFirst('Exception: ', ''));
    }
  }
}
