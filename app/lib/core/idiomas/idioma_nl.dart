/// Holandês (nl): configuração do idioma. Só o agente do holandês edita este
/// arquivo.
///
/// Passo a passo: `docs/superpowers/esqueleto-8-idiomas.md`. Fontes em
/// `docs/pesquisa/nl/`.
library;

import 'idioma_novo.dart';

/// Países de língua holandesa que o app atende.
const kDutchCountries = {'NL', 'SR'};

const idiomaNl = IdiomaNovo(
  code: 'nl',
  countries: kDutchCountries,
  // Bélgica: o calendário BE (o mesmo do francês) com os nomes em holandês
  // de `BE.nl.names.json`.
  calendarAlsoIn: {'BE'},
  contentFolder: 'nl',
  // As vozes em holandês ainda não foram geradas (o dono não decidiu o gasto
  // na ElevenLabs): o terço fala em inglês até lá. Vozes escolhidas em
  // `tool/audio/idiomas/nl.json`.
  audioPrefix: 'en',
  dateLocale: 'nl',
  // "donderdag 17 december", "december 2026": em holandês os dias e os meses
  // são escritos com minúscula e sem ponto depois do dia.
  longDate: 'EEEE d MMMM',
  monthYear: 'MMMM y',
  shortDate: 'EEEE d MMM',
  monthDay: 'EEE d MMM',
  novenaStart: 'd MMM',
  termsPage: 'gebruiksvoorwaarden.html',
  privacyPage: 'privacybeleid.html',
  // Leituras do dia em holandês (texto do lecionário de NL e de Flandres):
  // Evangelizo, "Dagelijks Evangelie". Respondeu 200 em 18/12/2026.
  readingsUrl: 'https://dagelijksevangelie.org/NL',
  // O holandês usa ë, ï, é, è, ö e ü, que `normalize()` já trata; nada a
  // somar em `searchLetters`.
  //
  // Padroeira: Nossa Senhora "ter Nood" de Heiloo, o maior santuário mariano
  // dos Países Baixos. O santuário não tem festa própria no calendário: o dia
  // é 15/8, Maria Tenhemelopneming, o grande dia de peregrinação a Heiloo (a
  // novena vai de 6 a 14/8). Só no calendário dos Países Baixos.
  patroness: PatronessDay(8, 15, countries: {'NL'}),
  // Moederdag: 2º domingo de maio nos Países Baixos e no Suriname (fonte em
  // `docs/pesquisa/nl/dias-especiais-nl.md`). A Bélgica já está na tabela.
  mothersDay: {
    'NL': MothersDayRule.nthSunday(5, 2),
    'SR': MothersDayRule.nthSunday(5, 2),
  },
);
