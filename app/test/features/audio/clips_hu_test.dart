import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/audio/audio_prefs.dart';
import 'package:rosario_vivo/features/audio/clips.dart';
import 'package:rosario_vivo/features/rosary/rosary_script.dart';

/// Ainda sem vozes em húngaro: o áudio do terço em húngaro usa as gravações
/// em inglês (`audioPrefix: 'en'` em idioma_hu.dart) até as vozes húngaras
/// serem geradas (tool/audio/idiomas/hu.json).
void main() {
  test('clip_asset_hu: por enquanto aponta para a pasta en_', () {
    expect(
      clipAsset(
        const RosaryStep('ave_maria', bead: 4),
        RosaryVoice.leo,
        AppLanguage.hu,
      ),
      'assets/audio/en_leo/ave_maria.mp3',
    );
  });

  test('every_step_has_a_file_hu: todo passo tem áudio nas 2 vozes', () {
    final faltando = <String>{};
    for (final voice in RosaryVoice.values) {
      for (final kind in RosaryKind.values) {
        for (final set in MysterySet.values) {
          for (final s in buildRosary(kind, set, const RosaryOptions())) {
            final path = clipAsset(s, voice, AppLanguage.hu);
            if (!File(path).existsSync()) faltando.add(path);
          }
        }
      }
    }
    expect(faltando, isEmpty);
  });

  test('amostra de voz em húngaro: arquivo existe', () {
    for (final v in RosaryVoice.values) {
      expect(File(voiceSampleAsset(v, AppLanguage.hu)).existsSync(), isTrue);
    }
  });
}
