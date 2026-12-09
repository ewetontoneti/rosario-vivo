import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/audio_port.dart';
import 'package:rosario_vivo/features/audio/rosary_audio.dart';
import 'package:rosario_vivo/features/rosary/rosary_done_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_audio_port.dart';
import '../../helpers/fake_brightness.dart';
import '../../helpers/fake_screen_awake.dart';

String _s(int i) => '{"kind":"terco","set":"gozosos","options":{},"index":$i}';

Future<FakeAudioPort> pumpModes(
  WidgetTester t, {
  required int index,
  Map<String, Object> prefs = const {},
  FakeScreenAwake? awake,
  FakeBrightness? brightness,
}) async {
  final port = FakeAudioPort();
  await pumpApp(
    t,
    awake: awake,
    brightness: brightness,
    prefs: {'terco.sessao': _s(index), ...prefs},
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
  await t.tap(find.text('Continuar o terço'));
  await t.pumpAndSettle();
  return port;
}

void main() {
  testWidgets('modo normal não toca sozinho', (t) async {
    final port = await pumpModes(t, index: 4);
    expect(port.played, isEmpty);
  });

  testWidgets('car_mode_autoplays_and_enlarges', (t) async {
    final awake = FakeScreenAwake();
    final port = await pumpModes(
      t,
      index: 4,
      awake: awake,
      prefs: {'terco.modo': 'carro'},
    );
    expect(port.played, ['assets/audio/leo/ave_maria.mp3']);
    expect(awake.on, isTrue);
    final scaler = MediaQuery.textScalerOf(
      t.element(find.textContaining('cheia de graça')),
    );
    expect(scaler.scale(10), closeTo(14, 0.01));
  });

  testWidgets('sleep_mode_stops_at_end_and_stays_dark', (t) async {
    final awake = FakeScreenAwake();
    final b = FakeBrightness();
    final port = await pumpModes(
      t,
      index: 79,
      awake: awake,
      brightness: b,
      prefs: {'terco.modo': 'dormir'},
    );
    expect(port.played, ['assets/audio/leo/salve_rainha.mp3']);
    expect(awake.on, isFalse);
    expect(b.dimmed, isTrue);
    port.finishClip();
    await t.pumpAndSettle();
    expect(find.byType(RosaryDoneScreen), findsOneWidget);
    expect(port.played.length, 1);
    expect(b.dimmed, isTrue);
  });

  testWidgets('mode_persists: escolher Modo carro no menu grava e toca', (
    t,
  ) async {
    final port = await pumpModes(t, index: 4);
    await t.tap(find.byKey(const Key('mode-menu')));
    await t.pumpAndSettle();
    await t.tap(find.text('Modo carro').last);
    await t.pumpAndSettle();
    final sp = await SharedPreferences.getInstance();
    expect(sp.getString('terco.modo'), 'carro');
    expect(port.isPlaying, isTrue);
  });
}
