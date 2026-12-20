/// Textos do calendário litúrgico em holandês (formas do Missaal e da
/// liturgische kalender da Conferência dos Bispos dos Países Baixos, como
/// aparecem na tabela do gcatholic.org em holandês: «1e zondag van de Advent»,
/// «Maandag in week 1 door het jaar», «Aswoensdag»). Ver
/// `docs/pesquisa/nl/calendarios/NL.md`.
library;

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'dates.dart';
import 'labels.dart';

class NlLabels implements LiturgyLabels {
  /// [saintNames] vem do `santoral_names.json` da pasta de conteúdo do nl; na
  /// Bélgica soma os nomes de `BE.nl.names.json`. O próprio dos Países Baixos
  /// e do Suriname já tem o `nombre` em holandês no JSON de cada país.
  const NlLabels([this.saintNames = const {}]);

  final Map<String, String> saintNames;

  static const _weekdays = [
    'Zondag',
    'Maandag',
    'Dinsdag',
    'Woensdag',
    'Donderdag',
    'Vrijdag',
    'Zaterdag',
  ];

  static const _fixed = {
    'christmas': 'Geboorte van de Heer (Kerstmis)',
    'mary_mother_of_god': 'Heilige Maria, Moeder van God',
    'epiphany': 'Openbaring des Heren',
    'baptism_of_the_lord': 'Doop van de Heer',
    'holy_family': 'Heilige Familie: Jezus, Maria en Jozef',
    'ash_wednesday': 'Aswoensdag',
    'palm_sunday': 'Palmzondag van het lijden van de Heer',
    'holy_thursday': 'Witte Donderdag',
    'good_friday': 'Goede Vrijdag: het lijden en sterven van de Heer',
    'holy_saturday': 'Stille Zaterdag',
    'easter_sunday': 'Pasen: Verrijzenis van de Heer',
    'divine_mercy_sunday':
        '2e zondag van Pasen (Zondag van de Goddelijke Barmhartigheid)',
    'ascension_of_the_lord': 'Hemelvaart van de Heer',
    'pentecost_sunday': 'Pinksteren',
    'most_holy_trinity': 'Heilige Drie-eenheid',
    'corpus_christi': 'Sacramentsdag: Lichaam en Bloed van Christus',
    'sacred_heart_of_jesus': 'Heilig Hart van Jezus',
    'christ_the_king': 'Christus, Koning van het heelal',
  };

  @override
  String get cacheId => 'NlLabels${saintNames.length}';

  @override
  String weekday(int wd) => _weekdays[wd - 1];

  @override
  String temporal(String id, LiturgicalTime t, DateTime date) {
    final fixed = _fixed[id];
    if (fixed != null) return fixed;
    final name = weekday(t.weekday);
    final w = t.week;
    final sunday = id.endsWith('_sunday');
    if (id.startsWith('holy_week_')) return 'Heilige $name';
    if (id.startsWith('easter_octave_')) {
      return t.weekday == 2 ? 'Paasmaandag' : '$name onder het octaaf van Pasen';
    }
    if (id.startsWith('advent_')) {
      if (sunday) return '${w}e zondag van de Advent';
      return date.month == 12 && date.day >= 17
          ? '$name ${date.day} december'
          : '$name in week $w van de Advent';
    }
    if (id.startsWith('christmas_octave_')) {
      return '${date.day - 24}e dag onder het octaaf van Kerstmis';
    }
    if (id.startsWith('before_epiphany_')) {
      return t.weekday == 1
          ? '2e zondag na Kerstmis'
          : '$name ${date.day} januari';
    }
    if (id.startsWith('after_epiphany_')) {
      return '$name ${date.day} januari';
    }
    if (id.startsWith('lent_')) {
      if (sunday) return '${w}e zondag van de Veertigdagentijd';
      return w == 0
          ? '$name na Aswoensdag'
          : '$name in week $w van de Veertigdagentijd';
    }
    if (id.startsWith('easter_')) {
      return sunday
          ? '${w}e zondag van Pasen'
          : '$name in week $w van de Paastijd';
    }
    if (id.startsWith('ordinary_')) {
      return sunday
          ? '${w}e zondag door het jaar'
          : '$name in week $w door het jaar';
    }
    throw StateError('Celebração do Tempo sem nome: $id');
  }

  @override
  String saint(String id, String fallback) => saintNames[id] ?? fallback;
}

/// Nomes dos santos em holandês (id → nome), do `santoral_names.json` da pasta
/// de conteúdo do nl (`contentPath`).
final santoralNamesNlProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    contentPath('santoral_names.json', AppLanguage.nl),
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Nomes em holandês das festas da Bélgica (o `BE.json` os tem em francês):
/// a chave `nomes` de `BE.nl.names.json` (como o `CH.de.names.json`).
final beNamesNlProvider = FutureProvider<Map<String, String>>((ref) async {
  final text = await ref.read(assetTextLoaderProvider)(
    'assets/conteudo/calendarios/BE.nl.names.json',
  );
  final j = jsonDecode(text) as Map<String, dynamic>;
  return (j['nomes'] as Map<String, dynamic>).cast<String, String>();
});

/// Textos do calendário com o app em nl (usado por `liturgyLabelsProvider`).
/// Na Bélgica soma os nomes de `BE.nl.names.json`.
LiturgyLabels nlLiturgyLabels(Ref ref) {
  final names = {...?ref.watch(santoralNamesNlProvider).value};
  if (ref.watch(calendarCountryProvider) == 'BE') {
    names.addAll(ref.watch(beNamesNlProvider).value ?? {});
  }
  return NlLabels(names);
}

/// Os nomes em nl ainda carregam? (`liturgicalDayProvider` espera por eles.)
bool nlLabelsLoading(Ref ref) =>
    ref.watch(santoralNamesNlProvider).isLoading ||
    (ref.watch(calendarCountryProvider) == 'BE' &&
        ref.watch(beNamesNlProvider).isLoading);
