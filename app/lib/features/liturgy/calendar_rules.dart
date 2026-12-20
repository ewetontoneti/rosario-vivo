/// Regras nacionais do calendário litúrgico: o que muda de um país para o
/// outro (Epifania, Ascensão, Corpus Christi, transferências para o domingo,
/// próprio nacional). O Brasil e o Calendário Romano Geral são os dois
/// conjuntos de regras embutidos.
library;

import 'calendar.dart';

enum EpiphanyRule { jan6, sundayJan2to8 }

class CalendarRules {
  const CalendarRules({
    required this.code,
    required this.epiphany,
    required this.ascensionOnSunday,
    required this.corpusOnSunday,
    this.toSunday = const {},
    this.immaculateKeepsAdventSunday = false,
    this.allSaintsSaturdayWhenNov2Sunday = false,
    this.proper = const [],
    this.removed = const {},
    this.variant,
  });

  /// 'BR', 'MX', 'ROMANO'...
  final String code;

  /// Versão do calendário do mesmo país por idioma: 'it' na Suíça com o app em
  /// italiano (soma o próprio de Lugano). Null no calendário comum.
  final String? variant;

  /// Chave do cache do ano: o país e, se houver, a versão.
  String get cacheKey => variant == null ? code : '$code.$variant';

  final EpiphanyRule epiphany;
  final bool ascensionOnSunday, corpusOnSunday;

  /// Ids do santoral levados ao domingo.
  final Set<String> toSunday;
  final bool immaculateKeepsAdventSunday, allSaintsSaturdayWhenNov2Sunday;

  /// Próprio nacional (soma ou substitui pelo id).
  final List<SantoralEntry> proper;

  /// Ids do geral que o país não celebra.
  final Set<String> removed;
}

const brazilRules = CalendarRules(
  code: 'BR',
  epiphany: EpiphanyRule.sundayJan2to8,
  ascensionOnSunday: true,
  corpusOnSunday: false,
  toSunday: {
    'peter_and_paul_apostles',
    'assumption_of_the_blessed_virgin_mary',
    'all_saints',
  },
  immaculateKeepsAdventSunday: true,
  allSaintsSaturdayWhenNov2Sunday: true,
);

/// Celebrações que o `santoral.json` traz só por causa do Brasil (próprio do
/// Brasil, fora do Calendário Romano Geral). Todo calendário que não é o do
/// Brasil as tira; os países que as celebram (ex.: Roque González no
/// Paraguai e na Argentina) as põem de volta no próprio JSON.
const brazilOnlyIds = {
  'joseph_de_anchieta_priest', // 9/6
  'paulina_of_the_agonizing_heart_of_jesus_visintainer_virgin', // 9/7
  'ignatius_de_azevedo_priest_and_companions_martyrs', // 17/7
  'dulce_lopes_pontes_virgin', // 13/8
  'andrew_de_soveral_and_ambrose_francis_ferro_priests', // 3/10
  'benedict_the_moor_religious', // 5/10
  'our_lady_of_aparecida', // 12/10
  'anthony_of_saint_anne_galvao_priest', // 25/10
  'roch_gonzalez_alphonsus_rodriguez_and_john_del_castillo_priests', // 19/11
  // São Pedro de Alcântara (19/10) não é do Calendário Romano Geral (saiu em
  // 1969); fica no Brasil (copadroeiro) e na Espanha (`ES.json`), conferido
  // nos calendários de 2026 do gcatholic.org.
  'peter_of_alcantara_priest', // 19/10
};

/// O que o Brasil mudou de lugar ou de grau no Calendário Romano Geral e que
/// os outros calendários devolvem ao lugar do Geral (conferido na tabela do
/// Calendário Romano Geral do gcatholic.org e nos calendários de MX, CO, AR,
/// ES, PE e US de 2026 a 2028):
/// - Santo Efrém: 9/6 (o Brasil o põe em 8/6 por causa de Anchieta);
/// - Agostinho Zhao Rong: 9/7 (no Brasil, 8/7, por causa de Paulina);
/// - Ponciano e Hipólito: 13/8 (no Brasil, 12/8, por causa de Dulce);
/// - Santa Faustina: 5/10 (no Brasil, 6/10, por causa de São Benedito);
/// - Nossa Senhora do Carmo e Santa Rosa de Lima: memória facultativa (no
///   Brasil, festa); Nossa Senhora de Guadalupe: memória facultativa (no
///   Brasil, festa, como em toda a América).
/// Os nomes daqui são só o reserva: o nome que aparece vem do arquivo de
/// nomes do idioma (`santoral_nombres.json`) ou do JSON do país.
const grcRestore = [
  SantoralEntry(
    id: 'ephrem_the_syrian_deacon',
    name: 'Ephrem the Syrian, deacon and doctor',
    month: 6,
    day: 9,
    grade: 'facultativa',
    color: LitColor.white,
  ),
  SantoralEntry(
    id: 'augustine_zhao_rong_priest_and_companions_martyrs',
    name: 'Augustine Zhao Rong and companions, martyrs',
    month: 7,
    day: 9,
    grade: 'facultativa',
    color: LitColor.red,
  ),
  SantoralEntry(
    id: 'our_lady_of_mount_carmel',
    name: 'Our Lady of Mount Carmel',
    month: 7,
    day: 16,
    grade: 'facultativa',
    color: LitColor.white,
  ),
  SantoralEntry(
    id: 'pontian_i_pope_and_hippolytus_of_rome_priest',
    name: 'Pontian and Hippolytus, martyrs',
    month: 8,
    day: 13,
    grade: 'facultativa',
    color: LitColor.red,
  ),
  SantoralEntry(
    id: 'rose_of_lima_virgin',
    name: 'Rose of Lima, virgin',
    month: 8,
    day: 23,
    grade: 'facultativa',
    color: LitColor.white,
  ),
  SantoralEntry(
    id: 'faustina_kowalska_virgin',
    name: 'Faustina Kowalska, virgin',
    month: 10,
    day: 5,
    grade: 'facultativa',
    color: LitColor.white,
  ),
  SantoralEntry(
    id: 'our_lady_of_guadalupe',
    name: 'Our Lady of Guadalupe',
    month: 12,
    day: 12,
    grade: 'facultativa',
    color: LitColor.white,
  ),
];

/// Calendário Romano Geral: sem o próprio do Brasil e com o Geral restaurado.
const romanRules = CalendarRules(
  code: 'ROMANO',
  epiphany: EpiphanyRule.jan6,
  ascensionOnSunday: false,
  corpusOnSunday: false,
  proper: grcRestore,
  removed: brazilOnlyIds,
);

/// Regras de um país. Por enquanto só o Brasil tem regras próprias; os outros
/// usam o Calendário Romano Geral (a Tarefa 4 carrega as regras por país).
CalendarRules rulesForCode(String code) =>
    code == 'BR' ? brazilRules : romanRules;
