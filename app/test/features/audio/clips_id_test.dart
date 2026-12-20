import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/audio/audio_prefs.dart';
import 'package:rosario_vivo/features/audio/clips.dart';
import 'package:rosario_vivo/features/rosary/rosary_script.dart';
/// Vozes em indonésio gravadas em 18/12: o terço
/// Sem vozes em indonésio ainda (o dono aprova antes de gerar): o terço
/// falado usa as vozes Bram e Maya (`audioPrefix: 'id'` em idioma_id.dart).
void main() {
  test('clip_asset_id_names: em indonésio a pasta é id_leo e id_elena', () {
    expect(
      clipAsset(
        const RosaryStep('ave_maria', bead: 4),
        RosaryVoice.leo,
        AppLanguage.id,
      ),
      'assets/audio/id_leo/ave_maria.mp3',
    );
  });

  test('every_step_has_a_file_id: todo passo tem áudio nas 2 vozes', () {
    final faltando = <String>{};
    for (final voice in RosaryVoice.values) {
      for (final kind in RosaryKind.values) {
        for (final set in MysterySet.values) {
          for (final s in buildRosary(kind, set, const RosaryOptions())) {
            final path = clipAsset(s, voice, AppLanguage.id);
            if (!File(path).existsSync()) faltando.add(path);
          }
        }
      }
    }
    expect(faltando, isEmpty);
  });

  test('amostra de voz em indonésio: arquivo existe', () {
    for (final v in RosaryVoice.values) {
      expect(File(voiceSampleAsset(v, AppLanguage.id)).existsSync(), isTrue);
    }
  });
}
