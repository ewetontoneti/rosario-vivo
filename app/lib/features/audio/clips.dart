import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/audio_port.dart';
import '../../core/locale_choice.dart';
import '../rosary/rosary_script.dart';
import 'audio_prefs.dart';

/// Arquivo de áudio de um passo do terço na voz e no idioma escolhidos.
/// Em espanhol os arquivos ficam em `assets/audio/es_<voz>/` e em inglês em
/// `assets/audio/en_<voz>/`.
String _folder(RosaryVoice voice, AppLanguage lang) => switch (lang) {
  // TODO(ptPT) Tarefa 3: pasta com as vozes de Portugal.
  AppLanguage.pt || AppLanguage.ptPT => voice.name,
  AppLanguage.es => 'es_${voice.name}',
  AppLanguage.en => 'en_${voice.name}',
};

String clipAsset(RosaryStep step, RosaryVoice voice, AppLanguage lang) {
  final id = step.announce
      ? 'misterio_${step.set!.name}_${step.mystery}'
      : step.prayerId;
  return 'assets/audio/${_folder(voice, lang)}/$id.mp3';
}

/// Amostra da voz (Glória) no idioma escolhido, para ouvir antes de trocar.
String voiceSampleAsset(RosaryVoice voice, AppLanguage lang) =>
    'assets/audio/${_folder(voice, lang)}/gloria.mp3';

/// As vozes em espanhol e em inglês estão no app (pastas es_* e en_* no
/// pubspec).
const kEsClipsBundled = true;

final esClipsBundledProvider = Provider<bool>((_) => kEsClipsBundled);

/// Há voz para tocar neste idioma? Sem os trechos do idioma, o terço fica só
/// no texto (nunca toca a voz de outro idioma sob o texto).
final audioReadyProvider = Provider<bool>((ref) {
  if (!ref.watch(audioPortProvider).available) return false;
  final lang = ref.watch(appLanguageProvider);
  // TODO(ptPT) Tarefa 3: sem voz de Portugal ainda, o terço fica só no texto.
  if (lang == AppLanguage.ptPT) return false;
  return lang == AppLanguage.pt || ref.watch(esClipsBundledProvider);
});
