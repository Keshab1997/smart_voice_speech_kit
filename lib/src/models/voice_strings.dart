/// Built-in English & বাংলা UI strings for `smart_voice_speech_kit`.
class VoiceStrings {
  const VoiceStrings({
    required this.speakTooltip,
    required this.stopTooltip,
    required this.settingsTitle,
    required this.settingsSubtitle,
    required this.slowLabel,
    required this.normalLabel,
    required this.fastLabel,
  });

  const VoiceStrings.en()
    : speakTooltip = 'Read aloud',
      stopTooltip = 'Stop reading',
      settingsTitle = 'Voice Reading Speed',
      settingsSubtitle = 'Adjust pronunciation speed for EN & বাংলা TTS',
      slowLabel = 'Slow',
      normalLabel = 'Normal',
      fastLabel = 'Fast';

  const VoiceStrings.bn()
    : speakTooltip = 'শুনে নিন',
      stopTooltip = 'পড়া বন্ধ করুন',
      settingsTitle = 'ভয়েস পড়ার গতি',
      settingsSubtitle = 'ইংরেজি ও বাংলা উচ্চারণের গতি ঠিক করুন',
      slowLabel = 'ধীর',
      normalLabel = 'স্বাভাবিক',
      fastLabel = 'দ্রুত';

  final String speakTooltip;
  final String stopTooltip;
  final String settingsTitle;
  final String settingsSubtitle;
  final String slowLabel;
  final String normalLabel;
  final String fastLabel;
}
