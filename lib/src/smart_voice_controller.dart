import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'backend/voice_backend.dart';
import 'models/voice_models.dart';
import 'speech_chunker.dart';

/// Manages EN/বাংলা TTS playback, sentence chunking, speed presets, and STT.
class SmartVoiceController extends ChangeNotifier {
  SmartVoiceController({
    required SharedPreferences prefs,
    this.backend = const NoopVoiceBackend(),
    this.englishLocale = 'en-IN',
    this.banglaLocale = 'bn-IN',
    this.maxChunkChars = 3200,
  }) : _prefs = prefs;

  static const String _speedKey = 'smart_voice_speed_v1';

  final SharedPreferences _prefs;
  final VoiceBackend backend;
  final String englishLocale;
  final String banglaLocale;
  final int maxChunkChars;

  bool _isSpeaking = false;
  bool _isListening = false;
  int _sessionToken = 0;

  static Future<SmartVoiceController> init({
    VoiceBackend backend = const NoopVoiceBackend(),
    String englishLocale = 'en-IN',
    String banglaLocale = 'bn-IN',
    SharedPreferences? prefs,
  }) async {
    final resolved = prefs ?? await SharedPreferences.getInstance();
    return SmartVoiceController(
      prefs: resolved,
      backend: backend,
      englishLocale: englishLocale,
      banglaLocale: banglaLocale,
    );
  }

  bool get isSpeaking => _isSpeaking;
  bool get isListening => _isListening;

  VoiceSpeedPreset get speedPreset =>
      VoiceSpeedPreset.fromName(_prefs.getString(_speedKey));

  Future<void> setSpeedPreset(VoiceSpeedPreset preset) async {
    await _prefs.setString(_speedKey, preset.name);
    notifyListeners();
  }

  /// Speaks [text] sequentially in safe chunks, automatically picking
  /// [banglaLocale] when বাংলা script is detected unless [localeOverride] is set.
  Future<void> speak(String text, {String? localeOverride}) async {
    await stop();
    final chunks = SpeechChunker.split(text, maxChars: maxChunkChars);
    if (chunks.isEmpty) return;

    final token = ++_sessionToken;
    _isSpeaking = true;
    notifyListeners();

    try {
      for (final chunk in chunks) {
        if (_sessionToken != token) break;
        final locale =
            localeOverride ??
            (SpeechChunker.containsBangla(chunk)
                ? banglaLocale
                : englishLocale);
        await backend.speakChunk(
          text: chunk,
          localeId: locale,
          rate: speedPreset.rate,
        );
      }
    } finally {
      if (_sessionToken == token) {
        _isSpeaking = false;
        notifyListeners();
      }
    }
  }

  Future<void> stop() async {
    _sessionToken++;
    final wasSpeaking = _isSpeaking;
    _isSpeaking = false;
    await backend.stopSpeaking();
    if (wasSpeaking) {
      notifyListeners();
    }
  }

  /// Captures a single spoken utterance via STT.
  Future<String?> listenOnce({bool bangla = false}) async {
    if (_isListening) return null;
    _isListening = true;
    notifyListeners();
    try {
      return await backend.listenOnce(
        localeId: bangla ? banglaLocale : englishLocale,
      );
    } finally {
      _isListening = false;
      notifyListeners();
    }
  }
}
