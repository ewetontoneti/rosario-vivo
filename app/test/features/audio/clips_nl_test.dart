import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/audio/audio_prefs.dart';
import 'package:rosario_vivo/features/audio/clips.dart';
import 'package:rosario_vivo/features/rosary/rosary_script.dart';

/// Em holandês o áudio fica nas pastas nl_leo e nl_elena (`audioPrefix: 'nl'`).
void main() {
  test('clip_asset_nl: aponta para a pasta nl_', () {
    expect(
      clipAsset(
        const RosaryStep('ave_maria', bead: 4),
        RosaryVoice.leo,
        AppLanguage.nl,
      ),
      'assets/audio/nl_leo/ave_maria.mp3',
    );
  });

  test('every_step_has_a_file_nl: todo passo tem áudio nas 2 vozes', () {
    final faltando = <String>{};
    for (final voice in RosaryVoice.values) {
      for (final kind in RosaryKind.values) {
        for (final set in MysterySet.values) {
          for (final s in buildRosary(kind, set, const RosaryOptions())) {
            final path = clipAsset(s, voice, AppLanguage.nl);
            if (!File(path).existsSync()) faltando.add(path);
          }
        }
      }
    }
    expect(faltando, isEmpty);
  });

  test('amostra de voz em holandês: arquivo existe', () {
    for (final v in RosaryVoice.values) {
      expect(File(voiceSampleAsset(v, AppLanguage.nl)).existsSync(), isTrue);
    }
  });
}
