# smart_voice_speech_kit

EN / বাংলা **Text-to-Speech & Speech-to-Text** toolkit for Flutter with automatic Bengali script detection, danda/sentence chunking, learner speed presets (`0.75x` / `1.0x` / `1.25x`), and Material 3 UI.

## Features

- **Automatic বাংলা vs English Locale Routing**: Detects Bengali Unicode characters per sentence (`bn-IN` vs `en-IN`).
- **3200-Char Sentence & Danda (`।`) Chunker**: Prevents Android TTS cutoff on long articles or OCR scans.
- **Zero Plugin Lock-In**: Pluggable `CallbackVoiceBackend` + `FakeVoiceBackend` for fast widget tests.
- **Ready-Made EN / বাংলা UI**: `SpeakIconButton` and `VoiceSettingsTile`.

## Install

```yaml
dependencies:
  smart_voice_speech_kit:
    git:
      url: https://github.com/Keshab1997/smart_voice_speech_kit.git
```

## License

MIT © Keshab Sarkar
