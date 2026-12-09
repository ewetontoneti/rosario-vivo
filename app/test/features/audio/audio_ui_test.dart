import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/audio_port.dart';
import 'package:rosario_vivo/features/audio/rosary_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_audio_port.dart';

const _s = '{"kind":"terco","set":"gozosos","options":{},"index":4}';

Future<FakeAudioPort> pumpWithAudio(
  WidgetTester t, {
  Map<String, Object> prefs = const {},
}) async {
  final port = FakeAudioPort();
  await pumpApp(
    t,
    prefs: {'terco.sessao': _s, ...prefs},
    extra: [
      audioPortProvider.overrideWithValue(port),
      audioGapsProvider.overrideWithValue(
        const AudioGaps(
          afterPrayer: Duration.zero,
          afterAnnounce: Duration.zero,
        ),
      ),
    ],
  );
  return port;
}

Future<void> openPrayer(WidgetTester t) async {
  await t.tap(find.text('Continuar o terço'));
  await t.pumpAndSettle();
}

Future<void> openOptions(WidgetTester t) async {
  await t.tap(find.text('Eu').last);
  await t.pumpAndSettle();
  await t.scrollUntilVisible(
    find.text('Ajustes do terço'),
    200,
    scrollable: find.byType(Scrollable).first,
  );
  await t.tap(find.text('Ajustes do terço'));
  await t.pumpAndSettle();
}

void main() {
  testWidgets('toggle_button_plays_and_pauses', (t) async {
    final port = await pumpWithAudio(t);
    await openPrayer(t);
    expect(find.text('Rezar com voz'), findsOneWidget);
    await t.tap(find.byKey(const Key('audio-toggle')));
    await t.pump();
    expect(port.played, ['assets/audio/leo/ave_maria.mp3']);
    expect(find.text('Pausar'), findsOneWidget);
    await t.tap(find.byKey(const Key('audio-toggle')));
    await t.pump();
    expect(port.isPlaying, isFalse);
    expect(find.text('Rezar com voz'), findsOneWidget);
  });

  testWidgets('audio_off_hides_button', (t) async {
    await pumpWithAudio(t, prefs: {'audio.ligado': false});
    await openPrayer(t);
    expect(find.byKey(const Key('audio-toggle')), findsNothing);
  });

  testWidgets('church_mode_stops_audio', (t) async {
    final port = await pumpWithAudio(t);
    await openPrayer(t);
    await t.tap(find.byKey(const Key('audio-toggle')));
    await t.pump();
    expect(port.isPlaying, isTrue);
    await t.tap(find.text('Modo igreja'));
    await t.pumpAndSettle();
    expect(port.isPlaying, isFalse);
    expect(find.byKey(const Key('audio-toggle')), findsNothing);
  });

  testWidgets('options_change_voice_and_speed', (t) async {
    final port = await pumpWithAudio(t);
    await openOptions(t);
    await t.scrollUntilVisible(
      find.text('Voz feminina (Elena)'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await t.ensureVisible(find.text('Voz feminina (Elena)'));
    await t.pumpAndSettle();
    await t.tap(find.text('Voz feminina (Elena)'));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const Key('preview-elena')));
    await t.pump();
    expect(port.played.last, 'assets/audio/elena/gloria.mp3');
    await t.scrollUntilVisible(
      find.text('0,9×'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await t.ensureVisible(find.text('0,9×'));
    await t.pumpAndSettle();
    await t.tap(find.text('0,9×'));
    await t.pumpAndSettle();
    expect(find.text('As vozes são geradas por computador.'), findsOneWidget);
    final sp = await SharedPreferences.getInstance();
    expect(sp.getString('audio.voz'), 'elena');
    expect(sp.getDouble('audio.velocidade'), 0.9);
  });

  testWidgets('credits_mention_generated_voices', (t) async {
    await pumpWithAudio(t);
    await t.tap(find.text('Eu').last);
    await t.pumpAndSettle();
    await t.scrollUntilVisible(
      find.textContaining('ElevenLabs'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(
      find.text(
        'Vozes do terço: Leo Antonio e Elena Vinter, geradas com ElevenLabs.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('letra 2.0 em 360x640 com o botão de voz, sem estouro', (
    t,
  ) async {
    t.view.physicalSize = const Size(360, 640);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await pumpWithAudio(t, prefs: {'display.textScale': 2.0});
    await openPrayer(t);
    expect(t.takeException(), isNull);
    expect(find.byKey(const Key('audio-toggle')), findsOneWidget);
  });
}
