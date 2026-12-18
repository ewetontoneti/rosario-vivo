import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/audio/audio_prefs.dart';
import 'package:rosario_vivo/features/audio/clips.dart';
import 'package:rosario_vivo/features/rosary/rosary_script.dart';

void main() {
  test('clip_asset_de_names: em alemão a pasta tem o prefixo de_', () {
    expect(
      clipAsset(
        const RosaryStep(
          'misterio',
          set: MysterySet.gloriosos,
          mystery: 2,
          announce: true,
        ),
        RosaryVoice.elena,
        AppLanguage.de,
      ),
      'assets/audio/de_elena/misterio_gloriosos_2.mp3',
    );
    expect(
      clipAsset(
        const RosaryStep('ave_maria', bead: 4),
        RosaryVoice.leo,
        AppLanguage.de,
      ),
      'assets/audio/de_leo/ave_maria.mp3',
    );
  });

  test(
    'every_step_has_a_file_de: todo passo tem áudio em alemão nas 2 vozes',
    () {
      final faltando = <String>{};
      for (final voice in RosaryVoice.values) {
        for (final kind in RosaryKind.values) {
          for (final set in MysterySet.values) {
            for (final s in buildRosary(kind, set, const RosaryOptions())) {
              final path = clipAsset(s, voice, AppLanguage.de);
              if (!File(path).existsSync()) faltando.add(path);
            }
          }
        }
      }
      expect(faltando, isEmpty);
    },
  );

  test('amostra de voz em alemão: pasta certa e arquivo existe', () {
    for (final v in RosaryVoice.values) {
      final pp = voiceSampleAsset(v, AppLanguage.de);
      expect(pp, 'assets/audio/de_${v.name}/gloria.mp3');
      expect(File(pp).existsSync(), isTrue);
    }
  });
}
