import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/audio_port.dart';
import 'package:rosario_vivo/features/audio/rosary_audio.dart';
import 'package:rosario_vivo/features/audio/sleep_music.dart';
import 'package:rosario_vivo/features/rosary/church_mode.dart';
import 'package:rosario_vivo/features/rosary/rosary_content.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_audio_port.dart';

String _session(int index) =>
    '{"kind":"terco","set":"gozosos","options":{},"index":$index}';

Future<(ProviderContainer, FakeAudioPort)> make(
  int index, {
  Map<String, Object> extra = const {'terco.modo': 'dormir'},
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

const _suave1 = 'assets/musica/suave_1.mp3';

void main() {
  test('no_dormir_toca_musica', () async {
    final (c, port) = await make(4);
    c.read(rosaryAudioProvider.notifier).play();
    await pumpEventQueue();
    expect(port.music, _suave1);
  });

  test('modo_normal_sem_musica', () async {
    final (c, port) = await make(4, extra: const {});
    c.read(rosaryAudioProvider.notifier).play();
    await pumpEventQueue();
    expect(port.played, isNotEmpty);
    expect(port.music, isNull);
    expect(port.musicStarts, isEmpty);
  });

  test('music_segue_pause_e_play', () async {
    final (c, port) = await make(4);
    final a = c.read(rosaryAudioProvider.notifier)..play();
    await pumpEventQueue();
    expect(port.music, _suave1);
    a.pause();
    await pumpEventQueue();
    expect(port.music, isNull);
    a.play();
    await pumpEventQueue();
    expect(port.music, _suave1);
    port.emit(AudioCommand.pause);
    await pumpEventQueue();
    expect(port.music, isNull);
  });

  test('musica_continua_ao_trocar_de_passo', () async {
    final (c, port) = await make(4);
    c.read(rosaryAudioProvider.notifier).play();
    await pumpEventQueue();
    port.finishClip();
    await pumpEventQueue();
    expect(port.music, _suave1);
    expect(port.musicStarts, hasLength(1));
  });

  test('fim_do_terco_para_musica', () async {
    final (c, port) = await make(79);
    c.read(rosaryAudioProvider.notifier).play();
    await pumpEventQueue();
    expect(port.music, _suave1);
    port.finishClip();
    await pumpEventQueue();
    expect(port.music, isNull);
  });

  test('trocar_faixa_tocando', () async {
    final (c, port) = await make(4);
    c.read(rosaryAudioProvider.notifier).play();
    await pumpEventQueue();
    c.read(sleepMusicPrefsProvider.notifier).setTrack(SleepTrack.suave2);
    await pumpEventQueue();
    expect(port.musicStarts.last, 'assets/musica/suave_2.mp3');
    expect(port.music, 'assets/musica/suave_2.mp3');
  });

  test('desligar_musica_nos_ajustes', () async {
    final (c, port) = await make(4);
    c.read(rosaryAudioProvider.notifier).play();
    await pumpEventQueue();
    c.read(sleepMusicPrefsProvider.notifier).setEnabled(false);
    await pumpEventQueue();
    expect(port.music, isNull);
    expect(port.played, isNotEmpty);
  });

  test('igreja_para_musica', () async {
    final (c, port) = await make(4);
    c.read(rosaryAudioProvider.notifier).play();
    await pumpEventQueue();
    c.read(churchModeProvider.notifier).toggle();
    await pumpEventQueue();
    expect(port.music, isNull);
  });

  test('prefs_gravam_e_voltam', () async {
    final (c, _) = await make(
      4,
      extra: const {'dormir.musica': false, 'dormir.faixa': 'suave3'},
    );
    final p = c.read(sleepMusicPrefsProvider);
    expect(p.enabled, isFalse);
    expect(p.track, SleepTrack.suave3);
    c.read(sleepMusicPrefsProvider.notifier).setTrack(SleepTrack.suave2);
    final sp = await SharedPreferences.getInstance();
    expect(sp.getString('dormir.faixa'), 'suave2');
  });

  testWidgets('opcao_musica', (t) async {
    final port = FakeAudioPort();
    await pumpApp(t, extra: [audioPortProvider.overrideWithValue(port)]);
    await t.tap(find.text('Eu').last);
    await t.pumpAndSettle();
    await t.scrollUntilVisible(
      find.text('Ajustes do terço'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await t.tap(find.text('Ajustes do terço'));
    await t.pumpAndSettle();
    await t.scrollUntilVisible(
      find.text('Música para dormir'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await t.pumpAndSettle();
    expect(find.text('Música para dormir'), findsOneWidget);
    for (final label in [
      'Gymnopédie nº 1 — Satie',
      'Prelúdio em Dó maior — Bach',
      'Noturno em Mi menor (póstumo) — Chopin',
    ]) {
      await t.scrollUntilVisible(
        find.text(label),
        100,
        scrollable: find.byType(Scrollable).last,
      );
      expect(
        find.widgetWithText(RadioListTile<SleepTrack>, label),
        findsOneWidget,
      );
    }
    RadioListTile<SleepTrack> tile(String l) =>
        t.widget(find.widgetWithText(RadioListTile<SleepTrack>, l));
    expect(tile('Prelúdio em Dó maior — Bach').enabled, isTrue);
    await t.tap(find.text('Prelúdio em Dó maior — Bach'));
    await t.pumpAndSettle();
    var sp = await SharedPreferences.getInstance();
    expect(sp.getString('dormir.faixa'), 'suave2');
    await t.scrollUntilVisible(
      find.text('Música para dormir'),
      -100,
      scrollable: find.byType(Scrollable).last,
    );
    await t.tap(find.widgetWithText(SwitchListTile, 'Música para dormir'));
    await t.pumpAndSettle();
    sp = await SharedPreferences.getInstance();
    expect(sp.getBool('dormir.musica'), isFalse);
    await t.scrollUntilVisible(
      find.text('Gymnopédie nº 1 — Satie'),
      100,
      scrollable: find.byType(Scrollable).last,
    );
    expect(tile('Gymnopédie nº 1 — Satie').enabled, isFalse);
  });
}
