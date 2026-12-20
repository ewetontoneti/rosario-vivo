/// Croata (hr): configuração do idioma. Só o agente do croata edita este
/// arquivo.
///
/// Passo a passo: `docs/superpowers/esqueleto-8-idiomas.md`. Fontes do
/// calendário, da padroeira e do Dia das Mães: `docs/pesquisa/hr/`.
library;

import 'idioma_novo.dart';

/// Países de língua croata que o app atende: a Croácia e a Bósnia e
/// Herzegovina (os católicos croatas usam os livros litúrgicos em croata).
const kCroatianCountries = {'HR', 'BA'};

const idiomaHr = IdiomaNovo(
  code: 'hr',
  countries: kCroatianCountries,
  contentFolder: 'hr',
  // As vozes em croata ainda não foram geradas (o dono decide o gasto na
  // ElevenLabs): até lá o terço fala com as vozes do inglês. Vozes escolhidas
  // em `tool/audio/idiomas/hr.json`.
  audioPrefix: 'en',
  dateLocale: 'hr',
  // «četvrtak, 17. prosinca»: o mês no genitivo (MMMM) depois do dia.
  longDate: 'EEEE, d. MMMM',
  // «prosinac 2026.»: o mês no nominativo (LLLL) sozinho.
  monthYear: 'LLLL y.',
  shortDate: 'EEEE, d. MMMM',
  monthDay: 'EEE, d. M.',
  novenaStart: 'd. MMMM',
  termsPage: 'uvjeti-koristenja.html',
  privacyPage: 'pravila-privatnosti.html',
  // Hrvatski institut za liturgijski pastoral (HBK): leituras do dia em
  // croata, as mesmas na Croácia e na Bósnia e Herzegovina.
  readingsUrl: 'https://hilp.hr/liturgija-dana/',
  // Busca sem acentos: «Križ» casa com «kriz». A `normalize()` já tira o
  // «ć» (do polonês); faltam č, š, ž e đ.
  searchLetters: {'č': 'c', 'š': 's', 'ž': 'z', 'đ': 'd'},
  // Blažena Djevica Marija Bistrička, 13 de julho (calendário da HBK, também
  // no da Bósnia e Herzegovina).
  patroness: PatronessDay(7, 13, countries: {'HR', 'BA'}),
  // Majčin dan: 2º domingo de maio na Croácia e na Bósnia e Herzegovina.
  mothersDay: {
    'HR': MothersDayRule.nthSunday(5, 2),
    'BA': MothersDayRule.nthSunday(5, 2),
  },
);
