/// Eslovaco (sk): configuração do idioma. Só o agente do eslovaco edita este
/// arquivo.
///
/// Passo a passo: `docs/superpowers/esqueleto-8-idiomas.md`. Fontes:
/// `docs/pesquisa/sk/` (calendário, leituras e dias especiais).
library;

import 'idioma_novo.dart';

/// Países de língua eslovaca que o app atende.
const kSlovakCountries = {'SK'};

const idiomaSk = IdiomaNovo(
  code: 'sk',
  countries: kSlovakCountries,
  contentFolder: 'sk',
  // As vozes eslovacas ainda não foram geradas (o dono decide o gasto na
  // ElevenLabs); até lá o terço fala com as vozes em inglês.
  audioPrefix: 'en',
  dateLocale: 'sk',
  // "štvrtok, 17. decembra" e "december 2026" (o mês sozinho fica no
  // nominativo: LLLL).
  longDate: 'EEEE, d. MMMM',
  monthYear: 'LLLL y',
  shortDate: 'EEEE, d. MMMM',
  monthDay: 'EEE d. M.',
  novenaStart: 'd. MMMM',
  termsPage: 'podmienky-pouzivania.html',
  privacyPage: 'ochrana-sukromia.html',
  // Liturgický kalendár da Conferência Episcopal Eslovaca: leituras do dia.
  readingsUrl: 'https://lc.kbs.sk/',
  searchLetters: {
    'č': 'c',
    'ď': 'd',
    'ľ': 'l',
    'ĺ': 'l',
    'ň': 'n',
    'ŕ': 'r',
    'š': 's',
    'ť': 't',
    'ý': 'y',
    'ž': 'z',
  },
  // Sedembolestná Panna Mária, padroeira da Eslováquia (15/9, solenidade).
  patroness: PatronessDay(9, 15),
  // Deň matiek: 2º domingo de maio (docs/pesquisa/sk/dias-especiais-sk.md).
  mothersDay: {'SK': MothersDayRule.nthSunday(5, 2)},
);
