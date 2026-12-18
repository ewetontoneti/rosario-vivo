/// Indonésio (id): configuração do idioma. Só o agente do indonésio edita este
/// arquivo.
///
/// Fontes e decisões: `docs/pesquisa/id/` (calendário, dias especiais,
/// orações). Passo a passo: `docs/superpowers/esqueleto-8-idiomas.md`.
library;

import 'idioma_novo.dart';

/// Países de língua indonésia que o app atende.
const kIndonesianCountries = {'ID'};

const idiomaId = IdiomaNovo(
  code: 'id',
  countries: kIndonesianCountries,
  contentFolder: 'id',
  // Ainda sem vozes próprias: o terço falado segue nas vozes do inglês até o
  // dono aprovar e gerar as vozes em indonésio (`tool/audio/idiomas/id.json`).
  audioPrefix: 'en',
  dateLocale: 'id',
  // "Kamis, 17 Desember", "Desember 2026", "Kam, 17 Des", "8 Des".
  longDate: 'EEEE, d MMMM',
  monthYear: 'MMMM y',
  shortDate: 'EEEE, d MMM',
  monthDay: 'EEE, d MMM',
  novenaStart: 'd MMM',
  termsPage: 'ketentuan.html',
  privacyPage: 'privasi.html',
  // Calendário litúrgico do mês com as leituras do dia (Iman Katolik).
  readingsUrl: 'https://www.imankatolik.or.id/kalender.php',
  // Indonésia não tem padroeira mariana nacional oficial: o convite usa a
  // solenidade da Assunção (15/8); ver `docs/pesquisa/id/dias-especiais-id.md`.
  patroness: PatronessDay(8, 15),
  // Hari Ibu: 22 de dezembro (Decreto Presidencial 316/1959).
  mothersDay: {'ID': MothersDayRule.fixed(12, 22)},
);
