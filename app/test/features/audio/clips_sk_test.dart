import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/audio/audio_prefs.dart';
import 'package:rosario_vivo/features/audio/clips.dart';
import 'package:rosario_vivo/features/rosary/rosary_script.dart';

/// As vozes em eslovaco ainda não foram geradas (gasto da ElevenLabs a decidir
/// pelo dono): enquanto `audioPrefix` for 'en', o terço em eslovaco fala com as
/// vozes do inglês, e todo passo precisa ter o arquivo em disco.
void main() {
  test('pasta de voz do sk: a do prefixo configurado', () {
    expect(
      clipAsset(
        const RosaryStep('ave_maria', bead: 4),
        RosaryVoice.leo,
        AppLanguage.sk,
      ),
      'assets/audio/${idiomaSk.audioPrefix}_leo/ave_maria.mp3',
    );
  });

  test('every_step_has_a_file_sk: todo passo tem áudio nas 2 vozes', () {
    final faltando = <String>{};
    for (final voice in RosaryVoice.values) {
      for (final kind in RosaryKind.values) {
        for (final set in MysterySet.values) {
          for (final s in buildRosary(kind, set, const RosaryOptions())) {
            final path = clipAsset(s, voice, AppLanguage.sk);
            if (!File(path).existsSync()) faltando.add(path);
          }
        }
      }
    }
    expect(faltando, isEmpty);
  });

  test('amostra de voz em eslovaco: arquivo existe', () {
    for (final v in RosaryVoice.values) {
      expect(File(voiceSampleAsset(v, AppLanguage.sk)).existsSync(), isTrue);
    }
  });
}
