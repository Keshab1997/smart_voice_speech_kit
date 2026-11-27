/// Pluggable TTS + STT adapter so apps wire `flutter_tts` / `speech_to_text`
/// in 1 line without forcing native plugin locks onto Web or test runs.
abstract class VoiceBackend {
  const VoiceBackend();

  Future<void> speakChunk({
    required String text,
    required String localeId,
    required double rate,
  });

  Future<void> stopSpeaking();

  Future<String?> listenOnce({required String localeId});
}

/// Safe default backend when no native TTS/STT plugin is attached yet.
class NoopVoiceBackend extends VoiceBackend {
  const NoopVoiceBackend();

  @override
  Future<void> speakChunk({
    required String text,
    required String localeId,
    required double rate,
  }) async {}

  @override
  Future<void> stopSpeaking() async {}

  @override
  Future<String?> listenOnce({required String localeId}) async => null;
}

/// 1-line callback adapter for `flutter_tts` and `speech_to_text`.
class CallbackVoiceBackend extends VoiceBackend {
  const CallbackVoiceBackend({
    required this.onSpeakChunk,
    required this.onStopSpeaking,
    this.onListenOnce,
  });

  final Future<void> Function(String text, String localeId, double rate)
  onSpeakChunk;
  final Future<void> Function() onStopSpeaking;
  final Future<String?> Function(String localeId)? onListenOnce;

  @override
  Future<void> speakChunk({
    required String text,
    required String localeId,
    required double rate,
  }) => onSpeakChunk(text, localeId, rate);

  @override
  Future<void> stopSpeaking() => onStopSpeaking();

  @override
  Future<String?> listenOnce({required String localeId}) async {
    if (onListenOnce == null) return null;
    return onListenOnce!(localeId);
  }
}

/// Deterministic voice backend for unit & widget tests.
class FakeVoiceBackend extends VoiceBackend {
  FakeVoiceBackend({this.cannedTranscript = 'Hello Bangla'});

  String? cannedTranscript;
  final List<String> spokenChunks = <String>[];
  final List<String> spokenLocales = <String>[];
  int stopCount = 0;

  @override
  Future<void> speakChunk({
    required String text,
    required String localeId,
    required double rate,
  }) async {
    spokenChunks.add(text);
    spokenLocales.add(localeId);
  }

  @override
  Future<void> stopSpeaking() async {
    stopCount++;
  }

  @override
  Future<String?> listenOnce({required String localeId}) async =>
      cannedTranscript;
}
