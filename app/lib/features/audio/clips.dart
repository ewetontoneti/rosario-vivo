import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/audio_port.dart';
import '../../core/locale_choice.dart';
import '../rosary/rosary_script.dart';
import 'audio_prefs.dart';

/// Arquivo de áudio de um passo do terço na voz e no idioma escolhidos.
/// Em espanhol os arquivos ficam em `assets/audio/es_<voz>/`.
String clipAsset(RosaryStep step, RosaryVoice voice, AppLanguage lang) {
  final id = step.announce
      ? 'misterio_${step.set!.name}_${step.mystery}'
      : step.prayerId;
  final folder = lang == AppLanguage.es ? 'es_${voice.name}' : voice.name;
  return 'assets/audio/$folder/$id.mp3';
}

/// Amostra da voz (Glória) no idioma escolhido, para ouvir antes de trocar.
String voiceSampleAsset(RosaryVoice voice, AppLanguage lang) =>
    'assets/audio/${lang == AppLanguage.es ? 'es_' : ''}${voice.name}/gloria.mp3';

/// As vozes em espanhol estão no app (pastas es_leo e es_elena no pubspec).
const kEsClipsBundled = true;

final esClipsBundledProvider = Provider<bool>((_) => kEsClipsBundled);

/// Há voz para tocar neste idioma? Sem os trechos do idioma, o terço fica só
/// no texto (nunca toca a voz de outro idioma sob o texto).
final audioReadyProvider = Provider<bool>((ref) {
  if (!ref.watch(audioPortProvider).available) return false;
  return ref.watch(appLanguageProvider) == AppLanguage.pt ||
      ref.watch(esClipsBundledProvider);
});
