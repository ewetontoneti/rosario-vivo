import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/audio_port.dart';
import 'package:rosario_vivo/features/audio/audio_prefs.dart';
import 'package:rosario_vivo/features/audio/rosary_audio.dart';
import 'package:rosario_vivo/features/rosary/rosary_content.dart';
import 'package:rosario_vivo/features/rosary/rosary_session.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_audio_port.dart';

String _session(int index, {String set = 'gozosos'}) =>
    '{"kind":"terco","set":"$set","options":{},"index":$index}';

Future<(ProviderContainer, FakeAudioPort)> make(
  int index, {
  Map<String, Object> extra = const {},
}) async {
  final port = FakeAudioPort();
  final c = ProviderContainer(
    overrides: [
      ...await testOverrides(
        prefs: {'terco.sessao': _session(index), ...extra},
      ),
      audioPortProvider.overrideWithValue(port),
      audioGapsProvider.overrideWithValue(
        const AudioGaps(
          afterPrayer: Duration.zero,
          afterAnnounce: Duration.zero,
        ),
      ),
    ],
  );
  addTearDown(c.dispose);
  await c.read(rosaryContentProvider.future);
  return (c, port);
}

int index(ProviderContainer c) => c.read(rosarySessionProvider)!.index;

void main() {
  test('plays_and_advances', () async {
    final (c, port) = await make(0);
    c.read(rosaryAudioProvider.notifier).play();
    await pumpEventQueue();
    expect(port.played, ['assets/audio/leo/sinal.mp3']);
    expect(c.read(rosaryAudioProvider), AudioPlayback.playing);
    expect(port.title, 'Sinal da Cruz');
    expect(port.showingPlaying, isTrue);
    port.finishClip();
    await pumpEventQueue();
    expect(index(c), 1);
    expect(port.played.last, 'assets/audio/leo/oferecimento.mp3');
  });

  test('pause_keeps_step', () async {
    final (c, port) = await make(4);
    final a = c.read(rosaryAudioProvider.notifier)..play();
    await pumpEventQueue();
    a.pause();
    await pumpEventQueue();
    expect(port.stops, greaterThan(0));
    expect(index(c), 4);
    expect(c.read(rosaryAudioProvider), AudioPlayback.paused);
    expect(port.showingPlaying, isFalse);
    a.play();
    await pumpEventQueue();
    expect(port.played, [
      'assets/audio/leo/ave_maria.mp3',
      'assets/audio/leo/ave_maria.mp3',
    ]);
  });

  test('manual_next_while_playing_advances_once', () async {
    final (c, port) = await make(5);
    c.read(rosaryAudioProvider.notifier).play();
    await pumpEventQueue();
    c.read(rosarySessionProvider.notifier).next();
    await pumpEventQueue();
    expect(index(c), 6);
    expect(port.played.length, 2);
    port.finishClip();
    await pumpEventQueue();
    expect(index(c), 7);
  });

  test('interruption_pauses_and_resumes_same_step', () async {
    final (c, port) = await make(12);
    c.read(rosaryAudioProvider.notifier).play();
    await pumpEventQueue();
    port.emit(AudioCommand.pause);
    await pumpEventQueue();
    expect(c.read(rosaryAudioProvider), AudioPlayback.paused);
    expect(index(c), 12);
    port.emit(AudioCommand.play);
    await pumpEventQueue();
    expect(c.read(rosaryAudioProvider), AudioPlayback.playing);
    expect(port.played, [port.played.first, port.played.first]);
    expect(index(c), 12);
  });

  test('comandos de fora: próxima e anterior', () async {
    final (c, port) = await make(10);
    c.read(rosaryAudioProvider.notifier).play();
    await pumpEventQueue();
    port.emit(AudioCommand.next);
    await pumpEventQueue();
    expect(index(c), 11);
    port.emit(AudioCommand.previous);
    await pumpEventQueue();
    expect(index(c), 10);
    port.emit(AudioCommand.stop);
    await pumpEventQueue();
    expect(c.read(rosaryAudioProvider), AudioPlayback.idle);
  });

  test('finishes_at_end', () async {
    final (c, port) = await make(79);
    c.read(rosaryAudioProvider.notifier).play();
    await pumpEventQueue();
    expect(port.played.last, 'assets/audio/leo/salve_rainha.mp3');
    port.finishClip();
    await pumpEventQueue();
    expect(c.read(rosarySessionProvider)!.finished, isTrue);
    expect(c.read(rosaryAudioProvider), AudioPlayback.idle);
    expect(port.clears, greaterThan(0));
    expect(port.played.length, 1);
  });

  test('uses_voice_and_speed', () async {
    final (c, port) = await make(
      0,
      extra: {'audio.voz': 'elena', 'audio.velocidade': 0.9},
    );
    c.read(rosaryAudioProvider.notifier).play();
    await pumpEventQueue();
    expect(port.played.single, 'assets/audio/elena/sinal.mp3');
    expect(port.speeds.single, 0.9);
  });

  test('sem porta disponível, play não faz nada', () async {
    final c = ProviderContainer(
      overrides: await testOverrides(prefs: {'terco.sessao': _session(0)}),
    );
    addTearDown(c.dispose);
    c.read(rosaryAudioProvider.notifier).play();
    await pumpEventQueue();
    expect(c.read(rosaryAudioProvider), AudioPlayback.idle);
  });

  test('áudio desligado nas preferências: play não faz nada', () async {
    final (c, port) = await make(0, extra: {'audio.ligado': false});
    c.read(rosaryAudioProvider.notifier).play();
    await pumpEventQueue();
    expect(port.played, isEmpty);
    expect(c.read(audioPrefsProvider).enabled, isFalse);
  });
}
