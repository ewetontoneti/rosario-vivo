import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/audio/audio_prefs.dart';
import 'package:rosario_vivo/features/audio/clips.dart';
import 'package:rosario_vivo/features/rosary/rosary_script.dart';

void main() {
  test('clip_asset_en_names: em inglês a pasta tem o prefixo en_', () {
    expect(
      clipAsset(
        const RosaryStep(
          'misterio',
          set: MysterySet.gloriosos,
          mystery: 2,
          announce: true,
        ),
        RosaryVoice.elena,
        AppLanguage.en,
      ),
      'assets/audio/en_elena/misterio_gloriosos_2.mp3',
    );
    expect(
      clipAsset(
        const RosaryStep('ave_maria', bead: 4),
        RosaryVoice.leo,
        AppLanguage.en,
      ),
      'assets/audio/en_leo/ave_maria.mp3',
    );
  });

  test(
    'every_step_has_a_file_en: todo passo tem áudio em inglês nas 2 vozes',
    () {
      final faltando = <String>{};
      for (final voice in RosaryVoice.values) {
        for (final kind in RosaryKind.values) {
          for (final set in MysterySet.values) {
            for (final s in buildRosary(kind, set, const RosaryOptions())) {
              final path = clipAsset(s, voice, AppLanguage.en);
              if (!File(path).existsSync()) faltando.add(path);
            }
          }
        }
      }
      expect(faltando, isEmpty);
    },
  );

  test('amostra de voz em inglês: pasta certa e arquivo existe', () {
    for (final v in RosaryVoice.values) {
      final en = voiceSampleAsset(v, AppLanguage.en);
      expect(en, 'assets/audio/en_${v.name}/gloria.mp3');
      expect(File(en).existsSync(), isTrue);
    }
  });
}
