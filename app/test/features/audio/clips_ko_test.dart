import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/audio/audio_prefs.dart';
import 'package:rosario_vivo/features/audio/clips.dart';
import 'package:rosario_vivo/features/rosary/rosary_script.dart';

// Em coreano o áudio fica nas pastas ko_leo e ko_elena (audioPrefix 'ko').
void main() {
  test('clip_asset_ko_names: em coreano a pasta é ko_leo e ko_elena', () {
    expect(
      clipAsset(
        const RosaryStep(
          'misterio',
          set: MysterySet.gloriosos,
          mystery: 2,
          announce: true,
        ),
        RosaryVoice.elena,
        AppLanguage.ko,
      ),
      'assets/audio/ko_elena/misterio_gloriosos_2.mp3',
    );
    expect(
      clipAsset(
        const RosaryStep('ave_maria', bead: 4),
        RosaryVoice.leo,
        AppLanguage.ko,
      ),
      'assets/audio/ko_leo/ave_maria.mp3',
    );
  });

  test(
    'every_step_has_a_file_ko: todo passo tem áudio em coreano nas 2 vozes',
    () {
      final faltando = <String>{};
      for (final voice in RosaryVoice.values) {
        for (final kind in RosaryKind.values) {
          for (final set in MysterySet.values) {
            for (final s in buildRosary(kind, set, const RosaryOptions())) {
              final path = clipAsset(s, voice, AppLanguage.ko);
              if (!File(path).existsSync()) faltando.add(path);
            }
          }
        }
      }
      expect(faltando, isEmpty);
    },
  );

  test('amostra de voz em coreano: arquivo existe', () {
    for (final v in RosaryVoice.values) {
      final pp = voiceSampleAsset(v, AppLanguage.ko);
      expect(pp, 'assets/audio/ko_${v.name}/gloria.mp3');
      expect(File(pp).existsSync(), isTrue);
    }
  });
}
