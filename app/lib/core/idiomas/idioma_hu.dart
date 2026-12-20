/// Húngaro (hu): configuração do idioma. Só o agente do húngaro edita este
/// arquivo.
///
/// Passo a passo: `docs/superpowers/esqueleto-8-idiomas.md`. Fontes:
/// `docs/pesquisa/hu/`.
library;

import 'idioma_novo.dart';

/// Países de língua húngara que o app atende.
const kHungarianCountries = {'HU'};

const idiomaHu = IdiomaNovo(
  code: 'hu',
  countries: kHungarianCountries,
  contentFolder: 'hu',
  // As vozes em húngaro ainda não foram geradas (o dono não decidiu o gasto
  // na ElevenLabs): o terço com voz continua em inglês até lá.
  audioPrefix: 'en',
  dateLocale: 'hu',
  // "december 17., csütörtök" e "2026. december": a ordem húngara (mês antes
  // do dia, ano antes do mês, ponto depois do número).
  longDate: 'MMMM d., EEEE',
  monthYear: 'y. MMMM',
  shortDate: 'MMMM d., EEEE',
  monthDay: 'MMM d., EEEE',
  novenaStart: 'MMMM d.',
  termsPage: 'felhasznalasi-feltetelek.html',
  privacyPage: 'adatvedelem.html',
  // Igenaptár da Conferência dos Bispos da Hungria: as leituras do dia.
  readingsUrl: 'https://igenaptar.katolikus.hu/nap/index.php',
  // ő e ű (acento duplo) não estão em normalize(); á, é, í, ó, ö, ú e ü já.
  searchLetters: {'ő': 'o', 'ű': 'u'},
  // Magyarok Nagyasszonya (Patrona Hungariae), solenidade em 8/10.
  patroness: PatronessDay(10, 8),
  // Anyák napja: 1º domingo de maio.
  mothersDay: {'HU': MothersDayRule.nthSunday(5, 1)},
);
