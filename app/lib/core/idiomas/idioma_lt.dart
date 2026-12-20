/// Lituano (lt): configuração do idioma. Só o agente do lituano edita este
/// arquivo.
///
/// Passo a passo: `docs/superpowers/esqueleto-8-idiomas.md`. Fontes em
/// `docs/pesquisa/lt/`.
library;

import 'idioma_novo.dart';

/// Países de língua lituana que o app atende.
const kLithuanianCountries = {'LT'};

/// O lituano: conteúdo em `assets/conteudo/lt/`. As vozes continuam as do
/// inglês até os mp3 em lituano serem gerados (`audioPrefix`).
const idiomaLt = IdiomaNovo(
  code: 'lt',
  countries: kLithuanianCountries,
  contentFolder: 'lt',
  // TODO(lt): trocar para 'lt' quando os mp3 de lt_leo/ e lt_elena/ existirem
  // (o dono ainda não liberou o gasto na ElevenLabs).
  audioPrefix: 'en',
  dateLocale: 'lt',
  // "gruodžio 18 d., penktadienis": mês no genitivo e "d." depois do dia.
  longDate: "MMMM d 'd.', EEEE",
  // "2026 m. gruodis".
  monthYear: "y 'm.' LLLL",
  shortDate: "MMMM d 'd.', EEEE",
  // Lista do mês: "gruodžio 18 d., pn".
  monthDay: "MMMM d 'd.', EEE",
  // "Prasideda lapkričio 7 d."
  novenaStart: "MMMM d 'd.'",
  termsPage: 'naudojimo-salygos.html',
  privacyPage: 'privatumo-politika.html',
  // Liturginis kalendorius da Katalikų interneto tarnyba (consultores: a
  // Comissão de Liturgia da LVK): as leituras do dia em lituano.
  readingsUrl: 'https://lk.katalikai.lt/',
  // ą, č, ę, ė, į, š, ų, ū, ž → sem sinal ("sveikas" acha "Sveika").
  searchLetters: {
    'ą': 'a',
    'č': 'c',
    'ę': 'e',
    'ė': 'e',
    'į': 'i',
    'š': 's',
    'ų': 'u',
    'ū': 'u',
    'ž': 'z',
  },
  // Aušros Vartų Gailestingumo Motina (Mãe da Misericórdia da Porta da
  // Aurora, Vilnius): solenidade em 16/11 em toda a Lituânia.
  patroness: PatronessDay(11, 16),
  // Motinos diena: 1º domingo de maio.
  mothersDay: {'LT': MothersDayRule.nthSunday(5, 1)},
);
