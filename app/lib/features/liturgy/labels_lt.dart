/// Textos do calendário litúrgico em lituano (formas das páginas diárias do
/// Liturginis kalendorius da LVK, lk.katalikai.lt: «I advento sekmadienis»,
/// «I Gavėnios sekmadienis», «V eilinis sekmadienis», «Ketvirtadienis po
/// Pelenės», «Didysis Pirmadienis», «Velykų antroji diena», «Sausio 8
/// diena»). Nos dias de semana o site põe só o dia ("Pirmadienis") e a
/// semana à parte; aqui vão juntos: «I eilinės savaitės pirmadienis».
library;

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'dates.dart';
import 'labels.dart';

class LtLabels implements LiturgyLabels {
  /// [saintNames] vem de `assets/conteudo/lt/santoral_names.json`; o próprio
  /// da Lituânia já tem o `nombre` em lituano no `LT.json`.
  const LtLabels([this.saintNames = const {}]);

  final Map<String, String> saintNames;

  static const _weekdays = [
    'sekmadienis',
    'pirmadienis',
    'antradienis',
    'trečiadienis',
    'ketvirtadienis',
    'penktadienis',
    'šeštadienis',
  ];

  static const _roman = [
    '', 'I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X', //
    'XI', 'XII', 'XIII', 'XIV', 'XV', 'XVI', 'XVII', 'XVIII', 'XIX', 'XX',
    'XXI', 'XXII', 'XXIII', 'XXIV', 'XXV', 'XXVI', 'XXVII', 'XXVIII',
    'XXIX', 'XXX', 'XXXI', 'XXXII', 'XXXIII', 'XXXIV',
  ];

  /// Ordinais femininos ("diena"): 2 → "antroji".
  static const _ordinalDay = [
    '', 'pirmoji', 'antroji', 'trečioji', 'ketvirtoji', 'penktoji', //
    'šeštoji', 'septintoji', 'aštuntoji',
  ];

  static const _months = [
    '', 'Sausio', 'Vasario', 'Kovo', 'Balandžio', 'Gegužės', 'Birželio', //
    'Liepos', 'Rugpjūčio', 'Rugsėjo', 'Spalio', 'Lapkričio', 'Gruodžio',
  ];

  static const _fixed = {
    'christmas': 'Mūsų Viešpaties Jėzaus Kristaus Gimimas (Kalėdos)',
    'mary_mother_of_god': 'Švč. Mergelė Marija, Dievo Gimdytoja',
    'epiphany': 'Kristaus Apsireiškimas (Trys Karaliai)',
    'baptism_of_the_lord': 'Kristaus Krikštas',
    'holy_family': 'Šventoji Šeima: Jėzus, Marija ir Juozapas',
    'ash_wednesday': 'Pelenų trečiadienis (Pelenė)',
    'palm_sunday': 'Kristaus Kančios (Verbų) sekmadienis',
    'holy_thursday': 'Didysis Ketvirtadienis',
    'good_friday': 'Didysis Penktadienis',
    'holy_saturday': 'Didysis Šeštadienis',
    'easter_sunday': 'Viešpaties Jėzaus Kristaus Prisikėlimas (Velykos)',
    'divine_mercy_sunday':
        'II Velykų sekmadienis – Atvelykis (Dievo Gailestingumo sekmadienis)',
    'ascension_of_the_lord': 'Kristaus Žengimas į dangų (Šeštinės)',
    'pentecost_sunday': 'Šventosios Dvasios Atsiuntimas (Sekminės)',
    'most_holy_trinity': 'Švenčiausioji Trejybė',
    'corpus_christi': 'Švč. Kristaus Kūnas ir Kraujas (Devintinės)',
    'sacred_heart_of_jesus': 'Švč. Jėzaus Širdis',
    'christ_the_king': 'Kristus, Visatos Valdovas (Kristus Karalius)',
  };

  @override
  String get cacheId => 'LtLabels${saintNames.length}';

  @override
  String weekday(int wd) => _weekdays[wd - 1];

  static String _cap(String s) => s[0].toUpperCase() + s.substring(1);

  @override
  String temporal(String id, LiturgicalTime t, DateTime date) {
    final fixed = _fixed[id];
    if (fixed != null) return fixed;
    final name = weekday(t.weekday);
    final w = _roman[t.week];
    final sunday = id.endsWith('_sunday');
    String dayOfMonth() => '${_months[date.month]} ${date.day} diena';
    if (id.startsWith('holy_week_')) return 'Didysis ${_cap(name)}';
    if (id.startsWith('easter_octave_')) {
      return 'Velykų ${_ordinalDay[t.weekday]} diena';
    }
    if (id.startsWith('advent_')) {
      if (sunday) return '$w advento sekmadienis';
      return date.month == 12 && date.day >= 17
          ? dayOfMonth()
          : '$w advento savaitės $name';
    }
    if (id.startsWith('christmas_octave_')) {
      return 'Kalėdų ${_ordinalDay[date.day - 24]} diena';
    }
    if (id.startsWith('before_epiphany_')) {
      return t.weekday == 1 ? 'II sekmadienis po Kalėdų' : dayOfMonth();
    }
    if (id.startsWith('after_epiphany_')) return dayOfMonth();
    if (id.startsWith('lent_')) {
      if (sunday) return '$w Gavėnios sekmadienis';
      return t.week == 0
          ? '${_cap(name)} po Pelenės'
          : '$w Gavėnios savaitės $name';
    }
    if (id.startsWith('easter_')) {
      return sunday ? '$w Velykų sekmadienis' : '$w Velykų savaitės $name';
    }
    if (id.startsWith('ordinary_')) {
      return sunday ? '$w eilinis sekmadienis' : '$w eilinės savaitės $name';
    }
    throw StateError('Celebração do Tempo sem nome: $id');
  }

  @override
  String saint(String id, String fallback) => saintNames[id] ?? fallback;
}

/// Nomes dos santos em lituano (id → nome), do `santoral_names.json` da pasta
/// de conteúdo do lt (`contentPath`).
final santoralNamesLtProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    contentPath('santoral_names.json', AppLanguage.lt),
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Textos do calendário com o app em lt (usado por `liturgyLabelsProvider`).
LiturgyLabels ltLiturgyLabels(Ref ref) =>
    LtLabels({...?ref.watch(santoralNamesLtProvider).value});

/// Os nomes em lt ainda carregam? (`liturgicalDayProvider` espera por eles.)
bool ltLabelsLoading(Ref ref) => ref.watch(santoralNamesLtProvider).isLoading;
