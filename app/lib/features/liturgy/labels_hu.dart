/// Textos do calendário litúrgico em húngaro (formas do Igenaptár da
/// Conferência dos Bispos da Hungria, igenaptar.katolikus.hu: «Advent 1.
/// vasárnapja», «1. adventi hét, kedd», «Évközi 18. vasárnap»,
/// «Hamvazószerda»).
library;

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'dates.dart';
import 'labels.dart';

class HuLabels implements LiturgyLabels {
  /// [saintNames] vem do `santoral_names.json` da pasta de conteúdo do hu. O
  /// próprio da Hungria já tem o `nombre` em húngaro no `HU.json`.
  const HuLabels([this.saintNames = const {}]);

  final Map<String, String> saintNames;

  /// Em húngaro o dia da semana se escreve com minúscula.
  static const _weekdays = [
    'vasárnap',
    'hétfő',
    'kedd',
    'szerda',
    'csütörtök',
    'péntek',
    'szombat',
  ];

  /// Os dias da Semana Santa têm nome próprio em húngaro.
  static const _holyWeek = {2: 'Nagyhétfő', 3: 'Nagykedd', 4: 'Nagyszerda'};

  static const _fixed = {
    'christmas': 'Urunk születése: Karácsony',
    'mary_mother_of_god': 'Szűz Mária, Isten Anyja',
    'epiphany': 'Urunk megjelenése: Vízkereszt',
    'baptism_of_the_lord': 'Urunk megkeresztelkedése',
    'holy_family': 'A Szent Család: Jézus, Mária és József',
    'ash_wednesday': 'Hamvazószerda',
    'palm_sunday': 'Virágvasárnap: az Úr szenvedésének vasárnapja',
    'holy_thursday': 'Nagycsütörtök',
    'good_friday': 'Nagypéntek: az Úr szenvedése',
    'holy_saturday': 'Nagyszombat',
    'easter_sunday': 'Húsvétvasárnap: Urunk feltámadása',
    'divine_mercy_sunday':
        'Húsvét 2. vasárnapja (az Isteni Irgalmasság vasárnapja)',
    'ascension_of_the_lord': 'Urunk mennybemenetele',
    'pentecost_sunday': 'Pünkösdvasárnap',
    'most_holy_trinity': 'Szentháromság vasárnapja',
    'corpus_christi': 'Krisztus Szent Teste és Vére: Úrnapja',
    'sacred_heart_of_jesus': 'Jézus Szentséges Szíve',
    'christ_the_king': 'Krisztus, a mindenség Királya',
  };

  @override
  String get cacheId => 'HuLabels${saintNames.length}';

  @override
  String weekday(int wd) => _weekdays[wd - 1];

  @override
  String temporal(String id, LiturgicalTime t, DateTime date) {
    final fixed = _fixed[id];
    if (fixed != null) return fixed;
    final name = weekday(t.weekday);
    final w = t.week;
    final sunday = id.endsWith('_sunday');
    if (id.startsWith('holy_week_')) {
      return _holyWeek[t.weekday] ?? 'Nagyhét, $name';
    }
    if (id.startsWith('easter_octave_')) {
      return t.weekday == 2 ? 'Húsvéthétfő' : 'Húsvét nyolcada, $name';
    }
    if (id.startsWith('advent_')) {
      if (sunday) return 'Advent $w. vasárnapja';
      return date.month == 12 && date.day >= 17
          ? 'Adventi köznap, december ${date.day}.'
          : '$w. adventi hét, $name';
    }
    if (id.startsWith('christmas_octave_')) {
      return 'Karácsony nyolcada, december ${date.day}.';
    }
    if (id.startsWith('before_epiphany_')) {
      return t.weekday == 1
          ? 'Karácsony utáni 2. vasárnap'
          : 'Karácsonyi idő, január ${date.day}.';
    }
    if (id.startsWith('after_epiphany_')) {
      return 'Karácsonyi idő, január ${date.day}.';
    }
    if (id.startsWith('lent_')) {
      if (sunday) return 'Nagyböjt $w. vasárnapja';
      return w == 0 ? 'Hamvazószerda utáni $name' : '$w. nagyböjti hét, $name';
    }
    if (id.startsWith('easter_')) {
      return sunday ? 'Húsvét $w. vasárnapja' : 'Húsvét $w. hete, $name';
    }
    if (id.startsWith('ordinary_')) {
      return sunday ? 'Évközi $w. vasárnap' : '$w. évközi hét, $name';
    }
    throw StateError('Celebração do Tempo sem nome: $id');
  }

  /// O nome do `santoral_names.json`; mas, quando o próprio da Hungria
  /// (`HU.json`) dá um título mais longo que começa ou contém esse nome
  /// (ex.: "Szent István király, Magyarország fővédőszentje", "Sarlós
  /// Boldogasszony (Szűz Mária látogatása Erzsébetnél)"), vale o título do
  /// próprio. Os nomes do calendário geral chegam em inglês e nunca contêm o
  /// nome húngaro, então fora da Hungria nada muda.
  @override
  String saint(String id, String fallback) {
    final n = saintNames[id];
    if (n == null) return fallback;
    return fallback != n && fallback.contains(n) ? fallback : n;
  }
}

/// Nomes dos santos em húngaro (id → nome), do `santoral_names.json` da pasta
/// de conteúdo do hu (`contentPath`).
final santoralNamesHuProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    contentPath('santoral_names.json', AppLanguage.hu),
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Textos do calendário com o app em hu (usado por `liturgyLabelsProvider`).
LiturgyLabels huLiturgyLabels(Ref ref) =>
    HuLabels({...?ref.watch(santoralNamesHuProvider).value});

/// Os nomes em hu ainda carregam? (`liturgicalDayProvider` espera por eles.)
bool huLabelsLoading(Ref ref) => ref.watch(santoralNamesHuProvider).isLoading;
