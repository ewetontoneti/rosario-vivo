import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/audio/audio_prefs.dart';
import 'package:rosario_vivo/features/audio/clips.dart';
import 'package:rosario_vivo/features/rosary/rosary_script.dart';

// As vozes em vietnamita ainda não foram geradas: enquanto isso o vietnamita
// toca o áudio em inglês (audioPrefix 'en' em idioma_vi.dart). Quando as
// vozes vi chegarem, trocar 'en_' por 'vi_' aqui.
void main() {
  test('clip_asset_vi_names: em vietnamita usa a pasta do áudio em inglês', () {
    expect(
      clipAsset(
        const RosaryStep(
          'misterio',
          set: MysterySet.gloriosos,
          mystery: 2,
          announce: true,
        ),
        RosaryVoice.elena,
        AppLanguage.vi,
      ),
      'assets/audio/en_elena/misterio_gloriosos_2.mp3',
    );
    expect(
      clipAsset(
        const RosaryStep('ave_maria', bead: 4),
        RosaryVoice.leo,
        AppLanguage.vi,
      ),
      'assets/audio/en_leo/ave_maria.mp3',
    );
  });

  test(
    'every_step_has_a_file_vi: todo passo tem áudio em vietnamita nas 2 vozes',
    () {
      final faltando = <String>{};
      for (final voice in RosaryVoice.values) {
        for (final kind in RosaryKind.values) {
          for (final set in MysterySet.values) {
            for (final s in buildRosary(kind, set, const RosaryOptions())) {
              final path = clipAsset(s, voice, AppLanguage.vi);
              if (!File(path).existsSync()) faltando.add(path);
            }
          }
        }
      }
      expect(faltando, isEmpty);
    },
  );

  test('amostra de voz em vietnamita: arquivo existe', () {
    for (final v in RosaryVoice.values) {
      final pp = voiceSampleAsset(v, AppLanguage.vi);
      expect(pp, 'assets/audio/en_${v.name}/gloria.mp3');
      expect(File(pp).existsSync(), isTrue);
    }
  });
}
