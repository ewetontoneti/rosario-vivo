/// Textos do calendário litúrgico em indonésio, nas formas dos calendários
/// litúrgicos católicos da Indonésia (Iman Katolik, KWI): «Hari Minggu Adven
/// I», «Senin Pekan Biasa II», «Rabu Abu», «Kamis sesudah Rabu Abu». As
/// semanas vêm em algarismos romanos, como nesses calendários.
library;

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'dates.dart';
import 'labels.dart';

class IdLabels implements LiturgyLabels {
  /// [saintNames] vem do `santoral_names.json` da pasta de conteúdo do id. O
  /// próprio da Indonésia já tem o `nombre` em indonésio em `ID.json`.
  const IdLabels([this.saintNames = const {}]);

  final Map<String, String> saintNames;

  static const _weekdays = [
    'Minggu',
    'Senin',
    'Selasa',
    'Rabu',
    'Kamis',
    'Jumat',
    'Sabtu',
  ];

  static const _fixed = {
    'christmas': 'Hari Raya Natal',
    'mary_mother_of_god': 'Hari Raya Santa Perawan Maria Bunda Allah',
    'epiphany': 'Hari Raya Penampakan Tuhan',
    'baptism_of_the_lord': 'Pesta Pembaptisan Tuhan',
    'holy_family': 'Pesta Keluarga Kudus: Yesus, Maria, dan Yusuf',
    'ash_wednesday': 'Rabu Abu',
    'palm_sunday': 'Hari Minggu Palma Mengenangkan Sengsara Tuhan',
    'holy_thursday': 'Kamis Putih',
    'good_friday': 'Jumat Agung Memperingati Sengsara Tuhan',
    'holy_saturday': 'Sabtu Suci',
    'easter_sunday': 'Hari Raya Paskah Kebangkitan Tuhan',
    'divine_mercy_sunday': 'Hari Minggu Paskah II (Minggu Kerahiman Ilahi)',
    'ascension_of_the_lord': 'Hari Raya Kenaikan Tuhan',
    'pentecost_sunday': 'Hari Raya Pentakosta',
    'most_holy_trinity': 'Hari Raya Tritunggal Mahakudus',
    'corpus_christi': 'Hari Raya Tubuh dan Darah Kristus',
    'sacred_heart_of_jesus': 'Hari Raya Hati Yesus yang Mahakudus',
    'christ_the_king': 'Hari Raya Tuhan Kita Yesus Kristus Raja Semesta Alam',
  };

  /// Dias da oitava do Natal: 26/12 é o 2º dia ("Hari Kedua").
  static const _ordinals = [
    'Kedua',
    'Ketiga',
    'Keempat',
    'Kelima',
    'Keenam',
    'Ketujuh',
  ];

  static const _months = {12: 'Desember', 1: 'Januari'};

  @override
  String get cacheId => 'IdLabels${saintNames.length}';

  @override
  String weekday(int wd) => _weekdays[wd - 1];

  /// Semana em algarismos romanos (1 a 34).
  static String roman(int n) {
    const tens = ['', 'X', 'XX', 'XXX'];
    const units = ['', 'I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX'];
    return '${tens[n ~/ 10]}${units[n % 10]}';
  }

  String _dated(String name, DateTime date) =>
      '$name, ${date.day} ${_months[date.month]}';

  @override
  String temporal(String id, LiturgicalTime t, DateTime date) {
    final fixed = _fixed[id];
    if (fixed != null) return fixed;
    final name = weekday(t.weekday);
    final w = roman(t.week);
    final sunday = id.endsWith('_sunday');
    if (id.startsWith('holy_week_')) return '$name dalam Pekan Suci';
    if (id.startsWith('easter_octave_')) return '$name dalam Oktaf Paskah';
    if (id.startsWith('advent_')) {
      if (sunday) return 'Hari Minggu Adven $w';
      return date.month == 12 && date.day >= 17
          ? _dated(name, date)
          : '$name Pekan Adven $w';
    }
    if (id.startsWith('christmas_octave_')) {
      return 'Hari ${_ordinals[date.day - 26]} dalam Oktaf Natal';
    }
    if (id.startsWith('before_epiphany_')) {
      return t.weekday == 1
          ? 'Hari Minggu II sesudah Natal'
          : _dated(name, date);
    }
    if (id.startsWith('after_epiphany_')) return _dated(name, date);
    if (id.startsWith('lent_')) {
      if (sunday) return 'Hari Minggu Prapaskah $w';
      return t.week == 0
          ? '$name sesudah Rabu Abu'
          : '$name Pekan Prapaskah $w';
    }
    if (id.startsWith('easter_')) {
      return sunday ? 'Hari Minggu Paskah $w' : '$name Pekan Paskah $w';
    }
    if (id.startsWith('ordinary_')) {
      return sunday ? 'Hari Minggu Biasa $w' : '$name Pekan Biasa $w';
    }
    throw StateError('Celebração do Tempo sem nome: $id');
  }

  @override
  String saint(String id, String fallback) => saintNames[id] ?? fallback;
}

/// Nomes dos santos em indonésio (id → nome), do `santoral_names.json` da pasta
/// de conteúdo do id (`contentPath`).
final santoralNamesIdProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    contentPath('santoral_names.json', AppLanguage.id),
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Textos do calendário com o app em id (usado por `liturgyLabelsProvider`).
LiturgyLabels idLiturgyLabels(Ref ref) =>
    IdLabels({...?ref.watch(santoralNamesIdProvider).value});

/// Os nomes em id ainda carregam? (`liturgicalDayProvider` espera por eles.)
bool idLabelsLoading(Ref ref) => ref.watch(santoralNamesIdProvider).isLoading;
