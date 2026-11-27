import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_voice_speech_kit/smart_voice_speech_kit.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  test('SpeechChunker detects বাংলা and splits on danda/periods safely', () {
    expect(SpeechChunker.containsBangla('স্বাগতম বন্ধু'), isTrue);
    expect(SpeechChunker.containsBangla('Hello world'), isFalse);

    final chunks = SpeechChunker.split(
      'প্রথম বাক্য। দ্বিতীয় বাক্য। তৃতীয় বাক্য।',
      maxChars: 28,
    );
    expect(chunks.length, greaterThan(1));
    expect(chunks.first, contains('প্রথম বাক্য।'));
  });

  test(
    'SmartVoiceController routes বাংলা chunks to bn-IN and English to en-IN',
    () async {
      final fake = FakeVoiceBackend(cannedTranscript: 'নমস্কার');
      final prefs = await SharedPreferences.getInstance();
      final controller = SmartVoiceController(
        prefs: prefs,
        backend: fake,
        maxChunkChars: 30,
      );

      await controller.speak('Hello learner. আজ আমরা ইংরেজি শিখব।');
      expect(fake.spokenChunks.length, 2);
      expect(fake.spokenLocales, <String>['en-IN', 'bn-IN']);
      expect(await controller.listenOnce(bangla: true), 'নমস্কার');
    },
  );

  testWidgets('VoiceSettingsTile & SpeakIconButton work in বাংলা mode', (
    WidgetTester tester,
  ) async {
    final fake = FakeVoiceBackend();
    final controller = await SmartVoiceController.init(backend: fake);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            actions: <Widget>[
              SpeakIconButton(
                controller: controller,
                text: 'আজকের খবর',
                strings: const VoiceStrings.bn(),
              ),
            ],
          ),
          body: VoiceSettingsTile(
            controller: controller,
            strings: const VoiceStrings.bn(),
          ),
        ),
      ),
    );

    expect(find.text('ভয়েস পড়ার গতি'), findsOneWidget);
    await tester.tap(find.text('ধীর'));
    await tester.pumpAndSettle();
    expect(controller.speedPreset, VoiceSpeedPreset.slow);

    await tester.tap(find.byType(SpeakIconButton));
    await tester.pumpAndSettle();
    expect(fake.spokenChunks, <String>['আজকের খবর']);
    expect(fake.spokenLocales, <String>['bn-IN']);
  });
}
