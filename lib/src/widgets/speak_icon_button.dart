import 'dart:async';

import 'package:flutter/material.dart';

import '../models/voice_strings.dart';
import '../smart_voice_controller.dart';

/// Material 3 play/stop speaker button for reading a passage aloud.
class SpeakIconButton extends StatelessWidget {
  const SpeakIconButton({
    super.key,
    required this.controller,
    required this.text,
    this.strings = const VoiceStrings.en(),
  });

  final SmartVoiceController controller;
  final String text;
  final VoiceStrings strings;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (BuildContext context, Widget? _) {
        final active = controller.isSpeaking;
        return IconButton(
          tooltip: active ? strings.stopTooltip : strings.speakTooltip,
          onPressed: () {
            if (active) {
              unawaited(controller.stop());
            } else {
              unawaited(controller.speak(text));
            }
          },
          icon: Icon(
            active ? Icons.stop_circle_outlined : Icons.volume_up_rounded,
          ),
        );
      },
    );
  }
}
