/// Textos do calendário litúrgico em croata (formas do Rimski misal, do
/// Hrvatski institut za liturgijski pastoral e dos calendários da HBK:
/// «Prva nedjelja došašća», «Ponedjeljak 1. tjedna kroz godinu», «Pepelnica»).
library;

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'dates.dart';
import 'labels.dart';

class HrLabels implements LiturgyLabels {
  /// [saintNames] vem do `santoral_names.json` da pasta de conteúdo do hr. O
  /// próprio da Croácia e da Bósnia e Herzegovina já tem o `nombre` em croata
  /// no JSON de cada país.
  const HrLabels([this.saintNames = const {}]);

  final Map<String, String> saintNames;

  static const _weekdays = [
    'Nedjelja',
    'Ponedjeljak',
    'Utorak',
    'Srijeda',
    'Četvrtak',
    'Petak',
    'Subota',
  ];

  /// Ordinais femininos (nedjelja) de 1 a 34, como nos calendários da HBK:
  /// «Dvadeset i prva nedjelja kroz godinu».
  static const _units = [
    'prva',
    'druga',
    'treća',
    'četvrta',
    'peta',
    'šesta',
    'sedma',
    'osma',
    'deveta',
  ];
  static const _teens = [
    'deseta',
    'jedanaesta',
    'dvanaesta',
    'trinaesta',
    'četrnaesta',
    'petnaesta',
    'šesnaesta',
    'sedamnaesta',
    'osamnaesta',
    'devetnaesta',
  ];

  static String _ordinal(int n) {
    if (n < 10) return _units[n - 1];
    if (n < 20) return _teens[n - 10];
    final tens = n < 30 ? 'dvadeset' : 'trideset';
    final u = n % 10;
    if (u == 0) return n == 20 ? 'dvadeseta' : 'trideseta';
    return '$tens i ${_units[u - 1]}';
  }

  /// «Treća nedjelja kroz godinu»: o ordinal com a inicial maiúscula.
  static String _sundayOrdinal(int n) {
    final o = _ordinal(n);
    return o[0].toUpperCase() + o.substring(1);
  }

  /// Dias da oitava de Natal (29 a 31/12 e os que não têm festa própria).
  static const _octaveDays = [
    'Prvi',
    'Drugi',
    'Treći',
    'Četvrti',
    'Peti',
    'Šesti',
    'Sedmi',
    'Osmi',
  ];

  static const _holyWeek = {
    2: 'Veliki ponedjeljak',
    3: 'Veliki utorak',
    4: 'Velika srijeda',
  };

  static const _fixed = {
    'christmas': 'Božić – Rođenje Gospodinovo',
    'mary_mother_of_god': 'Sveta Marija Bogorodica',
    'epiphany': 'Bogojavljenje',
    'baptism_of_the_lord': 'Krštenje Gospodinovo',
    'holy_family': 'Sveta Obitelj Isusa, Marije i Josipa',
    'ash_wednesday': 'Pepelnica',
    'palm_sunday': 'Cvjetnica – Nedjelja Muke Gospodnje',
    'holy_thursday': 'Veliki četvrtak',
    'good_friday': 'Veliki petak – Muka Gospodnja',
    'holy_saturday': 'Velika subota',
    'easter_sunday': 'Uskrs – Nedjelja Uskrsnuća Gospodinova',
    'divine_mercy_sunday':
        'Druga vazmena nedjelja (Nedjelja Božanskoga milosrđa)',
    'ascension_of_the_lord': 'Uzašašće Gospodinovo',
    'pentecost_sunday': 'Duhovi – Pedesetnica',
    'most_holy_trinity': 'Presveto Trojstvo',
    'corpus_christi': 'Tijelovo – Presveto Tijelo i Krv Kristova',
    'sacred_heart_of_jesus': 'Presveto Srce Isusovo',
    'christ_the_king': 'Krist Kralj svega stvorenja',
  };

  @override
  String get cacheId => 'HrLabels${saintNames.length}';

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
      return _holyWeek[t.weekday] ?? '$name Velikoga tjedna';
    }
    if (id.startsWith('easter_octave_')) {
      return t.weekday == 2 ? 'Uskrsni ponedjeljak' : '$name u vazmenoj osmini';
    }
    if (id.startsWith('advent_')) {
      if (sunday) return '${_sundayOrdinal(w)} nedjelja došašća';
      return date.month == 12 && date.day >= 17
          ? '$name, ${date.day}. prosinca'
          : '$name $w. tjedna došašća';
    }
    if (id.startsWith('christmas_octave_')) {
      return '${_octaveDays[date.day - 25]} dan božićne osmine';
    }
    if (id.startsWith('before_epiphany_')) {
      return t.weekday == 1
          ? 'Druga nedjelja po Božiću'
          : '$name, ${date.day}. siječnja';
    }
    if (id.startsWith('after_epiphany_')) {
      return '$name, ${date.day}. siječnja';
    }
    if (id.startsWith('lent_')) {
      if (sunday) return '${_sundayOrdinal(w)} korizmena nedjelja';
      return w == 0 ? '$name po Pepelnici' : '$name $w. korizmenog tjedna';
    }
    if (id.startsWith('easter_')) {
      return sunday
          ? '${_sundayOrdinal(w)} vazmena nedjelja'
          : '$name $w. vazmenog tjedna';
    }
    if (id.startsWith('ordinary_')) {
      return sunday
          ? '${_sundayOrdinal(w)} nedjelja kroz godinu'
          : '$name $w. tjedna kroz godinu';
    }
    throw StateError('Celebração do Tempo sem nome: $id');
  }

  @override
  String saint(String id, String fallback) => saintNames[id] ?? fallback;
}

/// Nomes dos santos em croata (id → nome), do `santoral_names.json` da pasta
/// de conteúdo do hr (`contentPath`).
final santoralNamesHrProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    contentPath('santoral_names.json', AppLanguage.hr),
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Textos do calendário com o app em hr (usado por `liturgyLabelsProvider`).
LiturgyLabels hrLiturgyLabels(Ref ref) =>
    HrLabels({...?ref.watch(santoralNamesHrProvider).value});

/// Os nomes em hr ainda carregam? (`liturgicalDayProvider` espera por eles.)
bool hrLabelsLoading(Ref ref) => ref.watch(santoralNamesHrProvider).isLoading;
