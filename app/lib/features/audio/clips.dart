import '../rosary/rosary_script.dart';
import 'audio_prefs.dart';

/// Arquivo de áudio de um passo do terço na voz escolhida.
String clipAsset(RosaryStep step, RosaryVoice voice) {
  final id = step.announce
      ? 'misterio_${step.set!.name}_${step.mystery}'
      : step.prayerId;
  return 'assets/audio/${voice.name}/$id.mp3';
}
