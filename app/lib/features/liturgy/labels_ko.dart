/// Textos do calendário litúrgico em coreano (formas da 매일미사 da Conferência
/// Episcopal da Coreia: «대림 제1주일», «연중 제3주간 월요일», «재의 수요일»).
/// Ver `docs/pesquisa/ko/leituras-ko.md`.
library;

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'dates.dart';
import 'labels.dart';

class KoLabels implements LiturgyLabels {
  /// [saintNames] vem do `santoral_names.json` da pasta de conteúdo do ko. O
  /// próprio da Coreia já tem o `nombre` em coreano no `KR.json`.
  const KoLabels([this.saintNames = const {}]);

  final Map<String, String> saintNames;

  static const _weekdays = [
    '일요일',
    '월요일',
    '화요일',
    '수요일',
    '목요일',
    '금요일',
    '토요일',
  ];

  static const _fixed = {
    'christmas': '주님 성탄 대축일',
    'mary_mother_of_god': '천주의 성모 마리아 대축일',
    'epiphany': '주님 공현 대축일',
    'baptism_of_the_lord': '주님 세례 축일',
    'holy_family': '예수, 마리아, 요셉의 성가정 축일',
    'ash_wednesday': '재의 수요일',
    'palm_sunday': '주님 수난 성지 주일',
    'holy_thursday': '주님 만찬 성목요일',
    'good_friday': '주님 수난 성금요일',
    'holy_saturday': '성토요일',
    'easter_sunday': '주님 부활 대축일',
    'divine_mercy_sunday': '부활 제2주일 (하느님의 자비 주일)',
    'ascension_of_the_lord': '주님 승천 대축일',
    'pentecost_sunday': '성령 강림 대축일',
    'most_holy_trinity': '지극히 거룩하신 삼위일체 대축일',
    'corpus_christi': '지극히 거룩하신 그리스도의 성체 성혈 대축일',
    'sacred_heart_of_jesus': '지극히 거룩하신 예수 성심 대축일',
    'christ_the_king': '온 누리의 임금이신 우리 주 예수 그리스도왕 대축일',
  };

  @override
  String get cacheId => 'KoLabels${saintNames.length}';

  @override
  String weekday(int wd) => _weekdays[wd - 1];

  @override
  String temporal(String id, LiturgicalTime t, DateTime date) {
    final fixed = _fixed[id];
    if (fixed != null) return fixed;
    final name = weekday(t.weekday);
    final w = t.week;
    final sunday = id.endsWith('_sunday');
    if (id.startsWith('holy_week_')) return '성주간 $name';
    if (id.startsWith('easter_octave_')) return '부활 팔일 축제 $name';
    if (id.startsWith('advent_')) {
      if (sunday) return '대림 제$w주일';
      return date.month == 12 && date.day >= 17
          ? '12월 ${date.day}일 $name'
          : '대림 제$w주간 $name';
    }
    if (id.startsWith('christmas_octave_')) {
      return '성탄 팔일 축제 제${date.day - 24}일';
    }
    if (id.startsWith('before_epiphany_')) {
      return t.weekday == 1 ? '성탄 후 제2주일' : '1월 ${date.day}일 $name';
    }
    if (id.startsWith('after_epiphany_')) return '1월 ${date.day}일 $name';
    if (id.startsWith('lent_')) {
      if (sunday) return '사순 제$w주일';
      return w == 0 ? '재의 수요일 다음 $name' : '사순 제$w주간 $name';
    }
    if (id.startsWith('easter_')) {
      return sunday ? '부활 제$w주일' : '부활 제$w주간 $name';
    }
    if (id.startsWith('ordinary_')) {
      return sunday ? '연중 제$w주일' : '연중 제$w주간 $name';
    }
    throw StateError('Celebração do Tempo sem nome: $id');
  }

  @override
  String saint(String id, String fallback) => saintNames[id] ?? fallback;
}

/// Nomes dos santos em coreano (id → nome), do `santoral_names.json` da pasta
/// de conteúdo do ko (`contentPath`).
final santoralNamesKoProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    contentPath('santoral_names.json', AppLanguage.ko),
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Textos do calendário com o app em ko (usado por `liturgyLabelsProvider`).
LiturgyLabels koLiturgyLabels(Ref ref) =>
    KoLabels({...?ref.watch(santoralNamesKoProvider).value});

/// Os nomes em ko ainda carregam? (`liturgicalDayProvider` espera por eles.)
bool koLabelsLoading(Ref ref) => ref.watch(santoralNamesKoProvider).isLoading;
