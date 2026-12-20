/// Textos do calendário litúrgico em eslovaco (formas do Liturgický kalendár
/// da Conferência Episcopal Eslovaca, lc.kbs.sk: «1. adventná nedeľa»,
/// «Pondelok 1. týždňa v Cezročnom období», «Popolcová streda»). Ver
/// `docs/pesquisa/sk/calendario-sk.md`.
library;

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'dates.dart';
import 'labels.dart';

class SkLabels implements LiturgyLabels {
  /// [saintNames] vem do `santoral_names.json` da pasta de conteúdo do sk. O
  /// próprio da Eslováquia já tem o `nombre` em eslovaco no `SK.json`.
  const SkLabels([this.saintNames = const {}]);

  final Map<String, String> saintNames;

  static const _weekdays = [
    'Nedeľa',
    'Pondelok',
    'Utorok',
    'Streda',
    'Štvrtok',
    'Piatok',
    'Sobota',
  ];

  /// Dias da oitava do Natal (26/12 = 2º dia).
  static const _octaveDays = {
    2: 'Druhý',
    3: 'Tretí',
    4: 'Štvrtý',
    5: 'Piaty',
    6: 'Šiesty',
    7: 'Siedmy',
  };

  static const _fixed = {
    'christmas': 'Narodenie Pána',
    'mary_mother_of_god': 'Panny Márie Bohorodičky',
    'epiphany': 'Zjavenie Pána',
    'baptism_of_the_lord': 'Krst Pána',
    'holy_family': 'Svätej rodiny – Ježiša, Márie a Jozefa',
    'ash_wednesday': 'Popolcová streda',
    'palm_sunday': 'Palmová (Kvetná) nedeľa – Nedeľa utrpenia Pána',
    'holy_thursday': 'Zelený štvrtok',
    'good_friday': 'Veľký piatok – Piatok utrpenia Pána',
    'holy_saturday': 'Biela sobota',
    'easter_sunday': 'Veľkonočná nedeľa Pánovho zmŕtvychvstania',
    'divine_mercy_sunday':
        '2. veľkonočná nedeľa alebo Nedeľa Božieho milosrdenstva',
    'ascension_of_the_lord': 'Nanebovstúpenie Pána',
    'pentecost_sunday': 'Zoslanie Ducha Svätého',
    'most_holy_trinity': 'Najsvätejšej Trojice',
    'corpus_christi': 'Najsvätejšieho Kristovho Tela a Krvi',
    'sacred_heart_of_jesus': 'Najsvätejšieho Srdca Ježišovho',
    'christ_the_king': 'Nášho Pána Ježiša Krista, Kráľa neba i zeme',
  };

  @override
  String get cacheId => 'SkLabels${saintNames.length}';

  @override
  String weekday(int wd) => _weekdays[wd - 1];

  @override
  String temporal(String id, LiturgicalTime t, DateTime date) {
    final fixed = _fixed[id];
    if (fixed != null) return fixed;
    final name = weekday(t.weekday);
    final w = t.week;
    final sunday = id.endsWith('_sunday');
    if (id.startsWith('holy_week_')) return '$name Svätého týždňa';
    if (id.startsWith('easter_octave_')) {
      return '$name vo Veľkonočnej oktáve';
    }
    if (id.startsWith('advent_')) {
      if (sunday) return '$w. adventná nedeľa';
      // O lc.kbs.sk escreve assim também de 17 a 24/12 ("Štvrtok po 3.
      // adventnej nedeli"), sem a data.
      return '$name po $w. adventnej nedeli';
    }
    if (id.startsWith('christmas_octave_')) {
      final n = _octaveDays[date.day - 24] ?? '${date.day - 24}.';
      return '$n deň v oktáve narodenia Pána';
    }
    if (id.startsWith('before_epiphany_')) {
      return t.weekday == 1
          ? '2. nedeľa po narodení Pána'
          : '$name vo Vianočnom období';
    }
    if (id.startsWith('after_epiphany_')) {
      return '$name vo Vianočnom období';
    }
    if (id.startsWith('lent_')) {
      if (sunday) return '$w. pôstna nedeľa';
      return w == 0
          ? '$name po Popolcovej strede'
          : '$name po $w. pôstnej nedeli';
    }
    if (id.startsWith('easter_')) {
      return sunday
          ? '$w. veľkonočná nedeľa'
          : '$name po $w. veľkonočnej nedeli';
    }
    if (id.startsWith('ordinary_')) {
      return sunday
          ? '$w. nedeľa v Cezročnom období'
          : '$name $w. týždňa v Cezročnom období';
    }
    throw StateError('Celebração do Tempo sem nome: $id');
  }

  @override
  String saint(String id, String fallback) => saintNames[id] ?? fallback;
}

/// Nomes dos santos em eslovaco (id → nome), do `santoral_names.json` da pasta
/// de conteúdo do sk (`contentPath`).
final santoralNamesSkProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    contentPath('santoral_names.json', AppLanguage.sk),
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Textos do calendário com o app em sk (usado por `liturgyLabelsProvider`).
LiturgyLabels skLiturgyLabels(Ref ref) =>
    SkLabels({...?ref.watch(santoralNamesSkProvider).value});

/// Os nomes em sk ainda carregam? (`liturgicalDayProvider` espera por eles.)
bool skLabelsLoading(Ref ref) => ref.watch(santoralNamesSkProvider).isLoading;
