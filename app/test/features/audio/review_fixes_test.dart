import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/audio_port.dart';
import 'package:rosario_vivo/features/audio/audio_prefs.dart';
import 'package:rosario_vivo/features/audio/rosary_audio.dart';
import 'package:rosario_vivo/features/rosary/rosary_done_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_audio_port.dart';
import '../../helpers/fake_brightness.dart';
import '../../helpers/fake_screen_awake.dart';

String _s(int i) => '{"kind":"terco","set":"gozosos","options":{},"index":$i}';

Future<FakeAudioPort> pumpIt(
  WidgetTester t, {
  required int index,
  Map<String, Object> prefs = const {},
  FakeScreenAwake? awake,
  FakeBrightness? brightness,
  RosaryAudioPort? port,
}) async {
  final p = FakeAudioPort();
  await pumpApp(
    t,
    awake: awake,
    brightness: brightness,
    prefs: {'terco.sessao': _s(index), ...prefs},
    extra: [
      audioPortProvider.overrideWithValue(port ?? p),
      audioGapsProvider.overrideWithValue(
        const AudioGaps(
          afterPrayer: Duration.zero,
          afterAnnounce: Duration.zero,
        ),
      ),
    ],
  );
  return p;
}

ProviderContainer container(WidgetTester t) =>
    ProviderScope.containerOf(t.element(find.byType(MaterialApp)));

void main() {
  testWidgets('I4: play vindo do fone/bloqueio é recusado no modo igreja', (
    t,
  ) async {
    final port = await pumpIt(t, index: 4, prefs: {'terco.modoIgreja': true});
    await t.tap(find.text('Continuar o terço'));
    await t.pumpAndSettle();
    port.emit(AudioCommand.play);
    await t.pump();
    expect(port.played, isEmpty);
  });

  testWidgets('I5: desligar "Rezar com voz" para o áudio que está tocando', (
    t,
  ) async {
    final port = await pumpIt(t, index: 4);
    final c = container(t);
    c.read(rosaryAudioProvider.notifier).play();
    await t.pump();
    expect(port.isPlaying, isTrue);
    c.read(audioPrefsProvider.notifier).setEnabled(false);
    await t.pump();
    expect(port.isPlaying, isFalse);
    expect(c.read(rosaryAudioProvider), AudioPlayback.idle);
  });

  testWidgets('I6: modo dormir gravado mas voz desligada → tela normal', (
    t,
  ) async {
    final awake = FakeScreenAwake();
    final b = FakeBrightness();
    await pumpIt(
      t,
      index: 4,
      awake: awake,
      brightness: b,
      prefs: {'terco.modo': 'dormir', 'audio.ligado': false},
    );
    await t.tap(find.text('Continuar o terço'));
    await t.pumpAndSettle();
    expect(awake.on, isTrue);
    expect(b.dimmed, isFalse);
  });

  testWidgets(
    'I6: sem áudio disponível, modo carro gravado não aumenta letra',
    (t) async {
      await pumpIt(
        t,
        index: 4,
        prefs: {'terco.modo': 'carro'},
        port: const NoAudioPort(),
      );
      await t.tap(find.text('Continuar o terço'));
      await t.pumpAndSettle();
      final scaler = MediaQuery.textScalerOf(
        t.element(find.textContaining('cheia de graça')),
      );
      expect(scaler.scale(10), closeTo(10, 0.01));
    },
  );

  testWidgets('I7: terço termina com a tela de oração fechada → concluído', (
    t,
  ) async {
    final port = await pumpIt(t, index: 79);
    await t.tap(find.text('Continuar o terço'));
    await t.pumpAndSettle();
    await t.tap(find.byKey(const Key('audio-toggle')));
    await t.pump();
    await t.tap(find.byTooltip('Fechar'));
    await t.pumpAndSettle();
    expect(port.isPlaying, isTrue);
    port.finishClip();
    await t.pumpAndSettle();
    expect(find.byType(RosaryDoneScreen), findsOneWidget);
  });
}
