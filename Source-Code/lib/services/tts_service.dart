import 'package:flutter_tts/flutter_tts.dart';

class TtsService {
  TtsService._();

  static final TtsService instance = TtsService._();

  final FlutterTts _flutterTts = FlutterTts();
  bool _initialized = false;

  Future<void> _ensureInitialized() async {
    if (_initialized) return;
    await _flutterTts.setLanguage('en-US');
    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.setVolume(1.0);
    await _flutterTts.setPitch(1.0);
    _initialized = true;
  }

  Future<void> speak(String text) async {
    final cleaned = text.trim();
    if (cleaned.isEmpty) return;
    try {
      await _ensureInitialized();
      await _flutterTts.stop();
      await _flutterTts.speak(cleaned);
    } catch (_) {
      // Ignore platform TTS errors so the UI remains responsive.
    }
  }

  Future<void> stop() async {
    if (!_initialized) return;
    try {
      await _flutterTts.stop();
    } catch (_) {
      // Ignore platform TTS stop errors.
    }
  }
}
