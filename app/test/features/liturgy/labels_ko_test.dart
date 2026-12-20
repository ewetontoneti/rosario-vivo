import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/labels_ko.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';
import 'package:rosario_vivo/features/liturgy/refs_ko.dart';
import 'package:rosario_vivo/features/prayers/prayers_content.dart';

import '../../helpers/app_harness.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

const _readingFiles = [
  'assets/conteudo/leituras.json',
  'assets/conteudo/leituras_propias.json',
  'assets/conteudo/leituras_propias.en.json',
  'assets/conteudo/leituras_propias.pt_PT.json',
  'assets/conteudo/leituras_propias.fr.json',
  'assets/conteudo/leituras_propias.it.json',
  'assets/conteudo/leituras_propias.pl.json',
  'assets/conteudo/leituras_propias.de.json',
  'assets/conteudo/leituras_propias.ko.json',
];

Map<String, List<Reading>> _readingsOf(List<String> files) {
  final all = <String, List<Reading>>{};
  for (final f in files) {
    for (final e in parseReadings(File(f).readAsStringSync()).entries) {
      all.putIfAbsent(e.key, () => e.value);
    }
  }
  return all;
}

Map<String, dynamic> _json(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

CalendarRules _rules(String code) => rulesFromJson(
  File('assets/conteudo/calendarios/$code.json').readAsStringSync(),
);

/// Em coreano não pode sobrar letra latina num nome de celebração.
final _latin = RegExp('[A-Za-z]');

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final names = _json(
    'assets/conteudo/ko/santoral_names.json',
  ).cast<String, String>();
  final table = _readingsOf(_readingFiles);
  const labels = KoLabels();
  final withNames = KoLabels(names);

  test('refKo converte os livros como a 매일미사 da CBCK', () {
    expect(refKo('Jo 3,16-18'), '요한 3,16-18');
    expect(refKo('At 2,1-11'), '사도 2,1-11');
    expect(refKo('Rm 8,31b-39'), '로마 8,31ㄴ-39');
    expect(refKo('Lc 1,26-38'), '루카 1,26-38');
    expect(refKo('Mc 16,15-20'), '마르 16,15-20');
    expect(refKo('Gn 49,2.8-10'), '창세 49,2.8-10');
    expect(refKo('Ex 24,3-8'), '탈출 24,3-8');
    expect(refKo('Hb 4,14-16'), '히브 4,14-16');
    expect(refKo('1Cor 7,25-35'), '1코린 7,25-35');
    expect(refKo('1 Jo 4,7-16'), '1요한 4,7-16');
    expect(refKo('Sb 3,1-9'), '지혜 3,1-9');
    expect(refKo('Eclo 3,2-6.12-14'), '집회 3,2-6.12-14');
    expect(refKo('Jn 3,1-10'), '요나 3,1-10');
    expect(refKo('Jó 19,1.23-27a'), '욥 19,1.23-27ㄱ');
    expect(
      refKo('Mt 1,16.18-21.24a ou Lc 2,41-51'),
      '마태 1,16.18-21.24ㄱ 또는 루카 2,41-51',
    );
    expect(refKo('Ap 12,10-12a e 13,1'), '묵시 12,10-12ㄱ과 13,1');
    expect(refKo('cf. Jo 15,16'), '요한 15,16 참조');
  });

  test('refKo: salmos com o número hebraico primeiro e o refrão ◎', () {
    expect(
      refKo('Sl 125(126),1-2ab.2cd-3.4-5.6 (R. 5)'),
      '시편 126(125),1-2ㄱㄴ.2ㄷㄹ-3.4-5.6 (◎ 5)',
    );
    expect(
      refKo('Sl 116(117),1.2 (R. Mc 16,15)'),
      '시편 117(116),1.2 (◎ 마르 16,15)',
    );
    // Variantes do refrão nos dados.
    expect(
      refKo('Sl 67(68),10-11.20-21 (R 33a)'),
      '시편 68(67),10-11.20-21 (◎ 33ㄱ)',
    );
    expect(refKo('Sl 121(122),1-2.3-4a (R:.1)'), '시편 122(121),1-2.3-4ㄱ (◎ 1)');
    expect(refKo('Sl 71(72),1-2.7-8 (R. cf 7)'), '시편 72(71),1-2.7-8 (◎ 7 참조)');
    expect(
      refKo('Sl 95(96),9-10a.c (R. 1a.3b)'),
      '시편 96(95),9-10ㄱ.ㄷ (◎ 1ㄱ.3ㄴ)',
    );
    expect(
      refKo('Sl 94(95),1-2 (R. 1Cor 16,22b e Ap 22,20c)'),
      '시편 95(94),1-2 (◎ 1코린 16,22ㄴ과 묵시 22,20ㄷ)',
    );
  });

  test('toda referência dos dados converte sem livro desconhecido', () {
    final bad = <String>[];
    var n = 0;
    for (final e in table.entries) {
      for (final r in e.value) {
        for (final ref in [r.ref, ?r.shortRef]) {
          final out = refKo(ref);
          n++;
          // Ester 4,17k-z e aa-hh: as partes gregas têm letras latinas
          // também no lecionário (ficam como estão).
          if (ref.startsWith('Est 4,17')) continue;
          final book = RegExp(
            r'^\d?[가-힣]+',
          ).firstMatch(out.replaceFirst(RegExp(r'^또는\s+'), ''))?.group(0);
          if (!koreanBookAbbreviations.contains(book) ||
              _latin.hasMatch(out.replaceAll(RegExp('[A-Z](?=[(,.)])'), ''))) {
            bad.add('${e.key}: $ref -> $out');
          }
        }
      }
    }
    expect(n, greaterThan(1000));
    expect(bad, isEmpty);
  });

  test('nomes do Tempo em coreano', () {
    String name(DateTime x) =>
        dayOf(x, santoral, rules: romanRules, labels: labels).main.name;
    expect(name(d(2026, 12, 25)), '주님 성탄 대축일');
    expect(name(d(2027, 1, 6)), '주님 공현 대축일');
    expect(name(d(2027, 1, 11)), '연중 제1주간 월요일');
    expect(name(d(2026, 11, 15)), '연중 제33주일');
    expect(name(d(2026, 11, 29)), '대림 제1주일');
    expect(name(d(2026, 12, 18)), '12월 18일 금요일');
    expect(name(d(2026, 12, 2)), '대림 제1주간 수요일');
    expect(name(d(2027, 2, 14)), '사순 제1주일');
    expect(name(d(2027, 3, 22)), '성주간 월요일');
    expect(name(d(2027, 2, 10)), '재의 수요일');
    expect(name(d(2027, 2, 11)), '재의 수요일 다음 목요일');
    expect(name(d(2027, 2, 15)), '사순 제1주간 월요일');
    expect(name(d(2027, 3, 29)), '부활 팔일 축제 월요일');
    expect(name(d(2027, 4, 6)), '부활 제2주간 화요일');
    expect(name(d(2027, 5, 2)), '부활 제6주일');
    expect(name(d(2026, 12, 30)), '성탄 팔일 축제 제6일');
    expect(name(d(2027, 1, 3)), '성탄 후 제2주일');
    expect(name(d(2027, 1, 4)), '1월 4일 월요일');
  });

  test('KR: 공현, 승천과 성체 성혈 대축일은 주일', () {
    final kr = _rules('KR');
    String name(DateTime x) =>
        dayOf(x, santoral, rules: kr, labels: labels).main.name;
    // 매일미사 (missa.cbck.or.kr) 2026: 4/1, 17/5, 7/6.
    expect(name(d(2026, 1, 4)), '주님 공현 대축일');
    expect(name(d(2026, 5, 17)), '주님 승천 대축일');
    expect(name(d(2026, 5, 14)), isNot('주님 승천 대축일'));
    expect(name(d(2026, 6, 7)), '지극히 거룩하신 그리스도의 성체 성혈 대축일');
    expect(name(d(2027, 1, 3)), '주님 공현 대축일');
    expect(name(d(2027, 5, 9)), '주님 승천 대축일');
    expect(name(d(2027, 5, 30)), '지극히 거룩하신 그리스도의 성체 성혈 대축일');
  });

  test('KR: 한국 순교 성인 대축일 em 20/9, com leituras', () {
    final kr = _rules('KR');
    for (final y in [2026, 2027, 2028, 2029]) {
      final day = dayOf(d(y, 9, 20), santoral, rules: kr, labels: labels);
      expect(
        day.main.id,
        'andrew_kim_tae_gon_priest_paul_chong_ha_sang_and_companions_martyrs',
        reason: '$y',
      );
      expect(day.main.rank, Rank.solemnity, reason: '$y');
      expect(day.main.name, startsWith('성 김대건 안드레아'));
      final r = readingsFor(day, table)!;
      expect(r.map((x) => x.kind), contains(ReadingKind.second));
      expect(refKo(r.first.ref), '지혜 3,1-9');
    }
  });

  test('KR: 복자 윤지충 바오로와 동료 순교자들 (29/5), memória', () {
    final kr = _rules('KR');
    // 2027: 29/5 é sábado do Tempo Comum.
    final day = dayOf(d(2027, 5, 29), santoral, rules: kr, labels: labels);
    final all = [day.main, ...day.optional];
    final c = all.firstWhere(
      (c) => c.id == 'paul_yun_ji_chung_and_companions_martyrs',
    );
    expect(c.name, '복자 윤지충 바오로와 동료 순교자들');
    expect(readingsFor(day, table), isNotEmpty);
  });

  test('KR: 8/12 é a padroeira da Igreja na Coreia', () {
    final kr = _rules('KR');
    final day = dayOf(d(2027, 12, 8), santoral, rules: kr, labels: labels);
    expect(day.main.rank, Rank.solemnity);
    expect(day.main.name, contains('한국 교회의 수호자'));
    expect(readingsFor(day, table), isNotEmpty);
  });

  test('santoral_names cobre todos os ids', () {
    for (final e in santoral.entries) {
      expect(names[e.id]?.trim(), isNotEmpty, reason: e.id);
    }
  });

  test(
    'nenhum nome vazio ou com letras latinas de 2024 a 2032 em KR e ROMANO',
    () {
      var checked = 0;
      for (final code in ['KR', 'ROMANO']) {
        final rules = code == 'ROMANO' ? romanRules : _rules(code);
        for (
          var x = d(2024, 1, 1);
          x.year <= 2032;
          x = d(x.year, x.month, x.day + 1)
        ) {
          final a = dayOf(x, santoral, rules: rules, labels: withNames);
          for (final c in [a.main, ...a.optional]) {
            expect(c.name.trim(), isNotEmpty, reason: '$code $x');
            expect(
              c.name,
              isNot(matches(_latin)),
              reason: '$code $x ${c.id}: ${c.name}',
            );
          }
          checked++;
        }
      }
      expect(checked, greaterThan(2 * 3200));
    },
    timeout: const Timeout(Duration(minutes: 4)),
  );

  test('festa nacional não facultativa sempre com leituras, 2026-2030', () {
    final rules = _rules('KR');
    for (final e in rules.proper) {
      if (e.grade == 'facultativa') continue;
      final kinds = table[e.readingKey]?.map((l) => l.kind).toSet();
      expect(kinds, contains(ReadingKind.gospel), reason: e.id);
      expect(kinds, contains(ReadingKind.first), reason: e.id);
    }
    final falhas = <String>[];
    for (
      var x = d(2026, 1, 1);
      !x.isAfter(d(2030, 12, 31));
      x = d(x.year, x.month, x.day + 1)
    ) {
      final l = dayOf(x, santoral, rules: rules, labels: labels);
      final t = readingsFor(l, table);
      if (t == null || t.isEmpty) falhas.add(x.toIso8601String());
    }
    expect(falhas, isEmpty);
  });

  test('cada próprio da KR tem nome em português', () {
    final pt = _json('assets/conteudo/calendarios/nomes_pt.KR.json');
    for (final e
        in _json('assets/conteudo/calendarios/KR.json')['propio'] as List) {
      expect(pt['KR.${e['id']}'], isNotNull, reason: e['id'] as String);
    }
  });

  test('leituras do dia e referências em coreano', () {
    for (final c in ['KR', 'ROMANO', 'US', null]) {
      expect(
        readingsUrlFor(AppLanguage.ko, c),
        'https://missa.cbck.or.kr/DailyMissa',
      );
    }
    expect(readingRefFor(AppLanguage.ko, 'Jo 3,16-18'), '요한 3,16-18');
  });

  Future<ProviderContainer> container(String lang, String country) async {
    final c = ProviderContainer(
      overrides: await testOverrides(
        prefs: {'pref.language': lang, 'pref.calendarCountry': country},
      ),
    );
    addTearDown(c.dispose);
    await c.read(santoralProvider.future);
    await c.read(rulesByCodeProvider.future);
    await c.read(santoralNamesKoProvider.future);
    return c;
  }

  test('app em coreano carrega a KR e mostra nomes em coreano', () async {
    final c = await container('ko', 'KR');
    final rules = c.read(calendarRulesProvider);
    expect(rules!.code, 'KR');
    final day = c.read(liturgicalDayProvider('2027-09-20'))!;
    expect(
      day.main.id,
      'andrew_kim_tae_gon_priest_paul_chong_ha_sang_and_companions_martyrs',
    );
    expect(day.main.rank, Rank.solemnity);
    final readings = await c.read(readingsTableProvider.future);
    expect(readingsFor(day, readings), isNotEmpty);
    expect(
      c.read(liturgicalDayProvider('2027-01-11'))!.main.name,
      '연중 제1주간 월요일',
    );
    final roman = await container('ko', 'ROMANO');
    expect(
      roman.read(liturgicalDayProvider('2027-12-08'))!.main.name,
      names['immaculate_conception_of_the_blessed_virgin_mary'],
    );
  });

  test('o cartão do santo bate com a festa própria da KR', () {
    final saints = parseSaints(
      File('assets/conteudo/ko/santos.json').readAsStringSync(),
    );
    final s =
        saints.forKey(
          'KR.andrew_kim_tae_gon_priest_paul_chong_ha_sang_and_companions_martyrs',
        ) ??
        saints.forDate(DateTime.utc(2027, 9, 20));
    expect(s!.name, startsWith('성 김대건 안드레아'));
    final y = saints.forKey('KR.paul_yun_ji_chung_and_companions_martyrs');
    expect(y!.name, contains('윤지충'));
  });
}
