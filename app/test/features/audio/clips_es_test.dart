import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/audio_port.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/audio/audio_prefs.dart';
import 'package:rosario_vivo/features/audio/clips.dart';
import 'package:rosario_vivo/features/audio/rosary_audio.dart';
import 'package:rosario_vivo/features/rosary/rosary_script.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_audio_port.dart';

const _s = '{"kind":"terco","set":"gozosos","options":{},"index":4}';

void main() {
  test('clip_asset_es_names: em espanhol a pasta tem o prefixo es_', () {
    expect(
      clipAsset(
        const RosaryStep(
          'misterio',
          set: MysterySet.dolorosos,
          mystery: 3,
          announce: true,
        ),
        RosaryVoice.elena,
        AppLanguage.es,
      ),
      'assets/audio/es_elena/misterio_dolorosos_3.mp3',
    );
    expect(
      clipAsset(
        const RosaryStep('ave_maria', bead: 4),
        RosaryVoice.leo,
        AppLanguage.es,
      ),
      'assets/audio/es_leo/ave_maria.mp3',
    );
  });

  test(
    'every_step_has_a_file_es: todo passo tem áudio em espanhol nas 2 vozes',
    () {
      final faltando = <String>{};
      for (final voice in RosaryVoice.values) {
        for (final kind in RosaryKind.values) {
          for (final set in MysterySet.values) {
            for (final s in buildRosary(kind, set, const RosaryOptions())) {
              final path = clipAsset(s, voice, AppLanguage.es);
              if (!File(path).existsSync()) faltando.add(path);
            }
          }
        }
      }
      expect(faltando, isEmpty);
    },
  );

  testWidgets('em es sem as vozes o botão de voz some e nada quebra', (
    t,
  ) async {
    final port = FakeAudioPort();
    await pumpApp(
      t,
      prefs: {'terco.sessao': _s, 'pref.language': 'es'},
      extra: [
        audioPortProvider.overrideWithValue(port),
        esClipsBundledProvider.overrideWithValue(false),
      ],
    );
    await t.tap(find.text('Continuar el rosario'));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('audio-toggle')), findsNothing);
    final c = ProviderScope.containerOf(t.element(find.byType(Scaffold).first));
    c.read(rosaryAudioProvider.notifier).play();
    await t.pump();
    expect(c.read(rosaryAudioProvider), AudioPlayback.idle);
    expect(port.played, isEmpty);
    expect(t.takeException(), isNull);
  });

  testWidgets('em es com as vozes no pacote o botão de voz aparece', (t) async {
    final port = FakeAudioPort();
    await pumpApp(
      t,
      prefs: {'terco.sessao': _s, 'pref.language': 'es'},
      extra: [
        audioPortProvider.overrideWithValue(port),
        esClipsBundledProvider.overrideWithValue(true),
      ],
    );
    await t.tap(find.text('Continuar el rosario'));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('audio-toggle')), findsOneWidget);
  });

  test('amostra de voz: pasta por idioma e arquivo existe', () {
    for (final v in RosaryVoice.values) {
      final es = voiceSampleAsset(v, AppLanguage.es);
      expect(es, 'assets/audio/es_${v.name}/gloria.mp3');
      expect(File(es).existsSync(), isTrue);
      final pt = voiceSampleAsset(v, AppLanguage.pt);
      expect(pt, 'assets/audio/${v.name}/gloria.mp3');
      expect(File(pt).existsSync(), isTrue);
    }
  });
}
