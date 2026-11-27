/// Learner-friendly TTS playback speed presets.
enum VoiceSpeedPreset {
  slow(0.75),
  normal(1.0),
  fast(1.25);

  const VoiceSpeedPreset(this.rate);
  final double rate;

  static VoiceSpeedPreset fromName(String? raw) {
    for (final preset in VoiceSpeedPreset.values) {
      if (preset.name == raw) return preset;
    }
    return VoiceSpeedPreset.normal;
  }
}
