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
  });

  /// 'BR', 'MX', 'ROMANO'...
  final String code;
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

const romanRules = CalendarRules(
  code: 'ROMANO',
  epiphany: EpiphanyRule.jan6,
  ascensionOnSunday: false,
  corpusOnSunday: false,
);

/// Regras de um país. Por enquanto só o Brasil tem regras próprias; os outros
/// usam o Calendário Romano Geral (a Tarefa 4 carrega as regras por país).
CalendarRules rulesForCode(String code) =>
    code == 'BR' ? brazilRules : romanRules;
