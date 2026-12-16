import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/audio/audio_prefs.dart';
import 'package:rosario_vivo/features/audio/clips.dart';
import 'package:rosario_vivo/features/rosary/rosary_script.dart';

void main() {
  test(
    'every_step_has_a_file: todo passo de todo terço tem áudio nas 2 vozes',
    () {
      final faltando = <String>{};
      for (final voice in RosaryVoice.values) {
        for (final kind in RosaryKind.values) {
          for (final set in MysterySet.values) {
            for (final s in buildRosary(kind, set, const RosaryOptions())) {
              final path = clipAsset(s, voice, AppLanguage.pt);
              if (!File(path).existsSync()) faltando.add(path);
            }
          }
        }
      }
      expect(faltando, isEmpty);
    },
  );

  test('clip_asset_names', () {
    expect(
      clipAsset(
        const RosaryStep(
          'misterio',
          set: MysterySet.dolorosos,
          mystery: 3,
          announce: true,
        ),
        RosaryVoice.elena,
        AppLanguage.pt,
      ),
      'assets/audio/elena/misterio_dolorosos_3.mp3',
    );
    expect(
      clipAsset(
        const RosaryStep('ave_maria', bead: 4),
        RosaryVoice.leo,
        AppLanguage.pt,
      ),
      'assets/audio/leo/ave_maria.mp3',
    );
  });
}
