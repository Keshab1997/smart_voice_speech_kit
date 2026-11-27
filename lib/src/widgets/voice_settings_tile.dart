import 'dart:async';

import 'package:flutter/material.dart';

import '../models/voice_models.dart';
import '../models/voice_strings.dart';
import '../smart_voice_controller.dart';

/// Drop-in Settings tile with a Slow / Normal / Fast TTS speed selector.
class VoiceSettingsTile extends StatelessWidget {
  const VoiceSettingsTile({
    super.key,
    required this.controller,
    this.strings = const VoiceStrings.en(),
  });

  final SmartVoiceController controller;
  final VoiceStrings strings;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (BuildContext context, Widget? _) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Row(
                children: <Widget>[
                  const Icon(Icons.record_voice_over_rounded),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          strings.settingsTitle,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        Text(
                          strings.settingsSubtitle,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              SegmentedButton<VoiceSpeedPreset>(
                segments: <ButtonSegment<VoiceSpeedPreset>>[
                  ButtonSegment<VoiceSpeedPreset>(
                    value: VoiceSpeedPreset.slow,
                    label: Text(strings.slowLabel),
                  ),
                  ButtonSegment<VoiceSpeedPreset>(
                    value: VoiceSpeedPreset.normal,
                    label: Text(strings.normalLabel),
                  ),
                  ButtonSegment<VoiceSpeedPreset>(
                    value: VoiceSpeedPreset.fast,
                    label: Text(strings.fastLabel),
                  ),
                ],
                selected: <VoiceSpeedPreset>{controller.speedPreset},
                onSelectionChanged: (Set<VoiceSpeedPreset> next) {
                  if (next.isNotEmpty) {
                    unawaited(controller.setSpeedPreset(next.first));
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
