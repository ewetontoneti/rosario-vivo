/// Textos do calendário litúrgico em vietnamita (formas do lịch phụng vụ da
/// Conferência dos Bispos do Vietnã e da página "Lời Chúa hằng ngày" do
/// Vatican News: «Chúa Nhật I Mùa Vọng», «Thứ Năm Tuần IX Thường Niên»,
/// «Thứ Tư Lễ Tro»). Semanas em algarismos romanos, como no lịch.
library;

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'dates.dart';
import 'labels.dart';

/// Algarismos romanos de 1 a 39 (semanas do Tempo).
String romanVi(int n) {
  const tens = ['', 'X', 'XX', 'XXX'];
  const units = ['', 'I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX'];
  return '${tens[n ~/ 10]}${units[n % 10]}';
}

class ViLabels implements LiturgyLabels {
  /// [saintNames] vem do `santoral_names.json` da pasta de conteúdo do vi; o
  /// próprio do Vietnã já tem o `nombre` em vietnamita no `VN.json`.
  const ViLabels([this.saintNames = const {}]);

  final Map<String, String> saintNames;

  static const _weekdays = [
    'Chúa Nhật',
    'Thứ Hai',
    'Thứ Ba',
    'Thứ Tư',
    'Thứ Năm',
    'Thứ Sáu',
    'Thứ Bảy',
  ];

  static const _fixed = {
    'christmas': 'Lễ Chúa Giáng Sinh',
    'mary_mother_of_god': 'Đức Maria, Mẹ Thiên Chúa',
    'epiphany': 'Lễ Chúa Hiển Linh',
    'baptism_of_the_lord': 'Lễ Chúa Giêsu chịu phép rửa',
    'holy_family': 'Lễ Thánh Gia: Chúa Giêsu, Đức Maria và Thánh Giuse',
    'ash_wednesday': 'Thứ Tư Lễ Tro',
    'palm_sunday': 'Chúa Nhật Lễ Lá - Tưởng niệm Chúa Thương Khó',
    'holy_thursday': 'Thứ Năm Tuần Thánh',
    'good_friday': 'Thứ Sáu Tuần Thánh - Tưởng niệm Chúa Chịu Chết',
    'holy_saturday': 'Thứ Bảy Tuần Thánh',
    'easter_sunday': 'Chúa Nhật Phục Sinh',
    'divine_mercy_sunday': 'Chúa Nhật II Phục Sinh (Lòng Chúa Thương Xót)',
    'ascension_of_the_lord': 'Lễ Chúa Thăng Thiên',
    'pentecost_sunday': 'Chúa Nhật Chúa Thánh Thần Hiện Xuống',
    'most_holy_trinity': 'Lễ Chúa Ba Ngôi',
    'corpus_christi': 'Lễ Mình Máu Thánh Chúa Kitô',
    'sacred_heart_of_jesus': 'Lễ Thánh Tâm Chúa Giêsu',
    'christ_the_king': 'Lễ Đức Giêsu Kitô, Vua Vũ Trụ',
  };

  @override
  String get cacheId => 'ViLabels${saintNames.length}';

  @override
  String weekday(int wd) => _weekdays[wd - 1];

  @override
  String temporal(String id, LiturgicalTime t, DateTime date) {
    final fixed = _fixed[id];
    if (fixed != null) return fixed;
    final name = weekday(t.weekday);
    final w = romanVi(t.week);
    final sunday = id.endsWith('_sunday');
    if (id.startsWith('holy_week_')) return '$name Tuần Thánh';
    if (id.startsWith('easter_octave_')) {
      return '$name trong Tuần Bát Nhật Phục Sinh';
    }
    if (id.startsWith('advent_')) {
      if (sunday) return 'Chúa Nhật $w Mùa Vọng';
      return date.month == 12 && date.day >= 17
          ? '$name, ngày ${date.day} tháng 12'
          : '$name Tuần $w Mùa Vọng';
    }
    if (id.startsWith('christmas_octave_')) {
      return 'Ngày thứ ${date.day - 24} trong Tuần Bát Nhật Giáng Sinh';
    }
    if (id.startsWith('before_epiphany_')) {
      return t.weekday == 1
          ? 'Chúa Nhật II sau Giáng Sinh'
          : '$name, ngày ${date.day} tháng 1';
    }
    if (id.startsWith('after_epiphany_')) {
      return '$name, ngày ${date.day} tháng 1';
    }
    if (id.startsWith('lent_')) {
      if (sunday) return 'Chúa Nhật $w Mùa Chay';
      return t.week == 0 ? '$name sau Lễ Tro' : '$name Tuần $w Mùa Chay';
    }
    if (id.startsWith('easter_')) {
      return sunday ? 'Chúa Nhật $w Phục Sinh' : '$name Tuần $w Phục Sinh';
    }
    if (id.startsWith('ordinary_')) {
      return sunday
          ? 'Chúa Nhật $w Thường Niên'
          : '$name Tuần $w Thường Niên';
    }
    throw StateError('Celebração do Tempo sem nome: $id');
  }

  @override
  String saint(String id, String fallback) => saintNames[id] ?? fallback;
}

/// Nomes dos santos em vietnamita (id → nome), do `santoral_names.json` da pasta
/// de conteúdo do vi (`contentPath`).
final santoralNamesViProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    contentPath('santoral_names.json', AppLanguage.vi),
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Textos do calendário com o app em vi (usado por `liturgyLabelsProvider`).
LiturgyLabels viLiturgyLabels(Ref ref) =>
    ViLabels({...?ref.watch(santoralNamesViProvider).value});

/// Os nomes em vi ainda carregam? (`liturgicalDayProvider` espera por eles.)
bool viLabelsLoading(Ref ref) => ref.watch(santoralNamesViProvider).isLoading;
