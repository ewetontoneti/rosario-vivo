import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/audio_port.dart';
import '../../core/locale_choice.dart';
import '../rosary/rosary_script.dart';
import 'audio_prefs.dart';

/// Arquivo de áudio de um passo do terço na voz e no idioma escolhidos.
/// Em espanhol os arquivos ficam em `assets/audio/es_<voz>/` e em inglês em
/// `assets/audio/en_<voz>/`; em português de Portugal, `assets/audio/ptpt_<voz>/`;
/// em francês, `assets/audio/fr_<voz>/`; em italiano, `assets/audio/it_<voz>/`; em polonês, `assets/audio/pl_<voz>/`; em alemão, `assets/audio/de_<voz>/`.
String _folder(RosaryVoice voice, AppLanguage lang) => switch (lang) {
  AppLanguage.pt => voice.name,
  AppLanguage.es => 'es_${voice.name}',
  AppLanguage.en => 'en_${voice.name}',
  AppLanguage.ptPT => 'ptpt_${voice.name}',
  AppLanguage.fr => 'fr_${voice.name}',
  AppLanguage.it => 'it_${voice.name}',
  AppLanguage.pl => 'pl_${voice.name}',
  AppLanguage.de => 'de_${voice.name}',
  // Plano 13: o prefixo fica em idiomas/idioma_<código>.dart (enquanto o
  // idioma não tem vozes, as do inglês).
  AppLanguage.id => '${idiomaId.audioPrefix}_${voice.name}',
  AppLanguage.vi => '${idiomaVi.audioPrefix}_${voice.name}',
  AppLanguage.ko => '${idiomaKo.audioPrefix}_${voice.name}',
  AppLanguage.hu => '${idiomaHu.audioPrefix}_${voice.name}',
  AppLanguage.nl => '${idiomaNl.audioPrefix}_${voice.name}',
  AppLanguage.hr => '${idiomaHr.audioPrefix}_${voice.name}',
  AppLanguage.sk => '${idiomaSk.audioPrefix}_${voice.name}',
  AppLanguage.lt => '${idiomaLt.audioPrefix}_${voice.name}',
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

/// As vozes em espanhol, inglês, português de Portugal, francês e italiano
/// estão no app (pastas es_*, en_*, ptpt_*, fr_*, it_*, pl_* e de_* no pubspec).
const kEsClipsBundled = true;

final esClipsBundledProvider = Provider<bool>((_) => kEsClipsBundled);

/// Há voz para tocar neste idioma? Sem os trechos do idioma, o terço fica só
/// no texto (nunca toca a voz de outro idioma sob o texto).
final audioReadyProvider = Provider<bool>((ref) {
  if (!ref.watch(audioPortProvider).available) return false;
  final lang = ref.watch(appLanguageProvider);
  return lang == AppLanguage.pt || ref.watch(esClipsBundledProvider);
});
