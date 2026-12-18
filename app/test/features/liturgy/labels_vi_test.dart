import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/labels_vi.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';
import 'package:rosario_vivo/features/liturgy/refs_vi.dart';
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
  'assets/conteudo/leituras_propias.vi.json',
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

/// Marcas de nomes em francês, português, inglês, italiano, polonês ou alemão.
final _foreign = RegExp(
  r'\b(Saint|Sainte|Notre|Dame|São|Nossa|Beato|Our Lady|Blessed|San|Santa|Santo|Nuestra Señora|Madonna|Hl\.|Sel\.)\b|Św\.|\bSt\.',
  unicode: true,
);

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final names = _json(
    'assets/conteudo/vi/santoral_names.json',
  ).cast<String, String>();
  final table = _readingsOf(_readingFiles);
  final labels = ViLabels(names);

  test('refVi converte os livros como o lecionário vietnamita', () {
    expect(refVi('Jo 3,16-18'), 'Ga 3,16-18');
    expect(refVi('At 2,1-11'), 'Cv 2,1-11');
    expect(refVi('Rm 8,31b-39'), 'Rm 8,31b-39');
    expect(refVi('Lc 1,26-38'), 'Lc 1,26-38');
    expect(refVi('Mc 16,15-20'), 'Mc 16,15-20');
    expect(refVi('Gn 49,2.8-10'), 'St 49,2.8-10');
    expect(refVi('Ex 24,3-8'), 'Xh 24,3-8');
    expect(refVi('Dt 6,4-9'), 'Đnl 6,4-9');
    expect(refVi('Hb 4,14-16'), 'Dt 4,14-16');
    expect(refVi('Ap 11,19a; 12,1-6a.10ab'), 'Kh 11,19a; 12,1-6a.10ab');
    expect(refVi('1Cor 7,25-35'), '1 Cr 7,25-35');
    expect(refVi('1 Jo 4,7-16'), '1 Ga 4,7-16');
    expect(refVi('2Mc 7,1.20-23.27b-29'), '2 Mcb 7,1.20-23.27b-29');
    expect(refVi('2Tm 2,8-15'), '2 Tm 2,8-15');
    expect(refVi('Ef 1,17-23'), 'Ep 1,17-23');
    expect(refVi('Fl 4,6-9'), 'Pl 4,6-9');
    expect(refVi('Tg 1,17-18'), 'Gc 1,17-18');
    expect(refVi('Sb 3,1-9'), 'Kn 3,1-9');
    expect(refVi('Eclo 3,2-6.12-14'), 'Hc 3,2-6.12-14');
    expect(refVi('Jn 3,1-10'), 'Gn 3,1-10');
    expect(refVi('Jó 19,1.23-27a'), 'G 19,1.23-27a');
    expect(
      refVi('Mt 1,16.18-21.24a ou Lc 2,41-51'),
      'Mt 1,16.18-21.24a hoặc Lc 2,41-51',
    );
    expect(refVi('Ap 12,10-12a e 13,1'), 'Kh 12,10-12a và 13,1');
    expect(refVi('cf. Jo 15,16'), 'x. Ga 15,16');
  });

  test('refVi: salmos na numeração grega do lecionário vietnamita', () {
    // Vatican News (vi), 24/11/2026: "Tv 125,1-2ab.2cd-3.4-5.6"; 17/5/2026:
    // "Tv 46,2-3.6-7.8-9". A CNBB escreve "Sl 125(126)": fica o 1º número.
    expect(
      refVi('Sl 125(126),1-2ab.2cd-3.4-5.6'),
      'Tv 125,1-2ab.2cd-3.4-5.6',
    );
    expect(
      refVi('Sl 71(72),1-2.3-4.7-8.17 (R. 7)'),
      'Tv 71,1-2.3-4.7-8.17 (Đ. 7)',
    );
    expect(refVi('Sl 113A(114),1-2.3-4'), 'Tv 113A,1-2.3-4');
    expect(refVi('Sl 116(117),1.2 (R. Mc 16,15)'), 'Tv 116,1.2 (Đ. Mc 16,15)');
  });

  test('toda referência dos dados converte sem livro desconhecido', () {
    final bad = <String>[];
    var n = 0;
    for (final e in table.entries) {
      for (final r in e.value) {
        for (final ref in [r.ref, ?r.shortRef]) {
          final out = refVi(ref);
          n++;
          final book = RegExp(
            r'^(\d )?[A-ZĐÔ][A-Za-zđô]*',
          ).firstMatch(out.replaceFirst(RegExp(r'^(hoặc|x\.)\s+'), ''))?.group(0);
          if (!vietnameseBookAbbreviations.contains(book) ||
              RegExp(r'\d[(\[]\d|\bSl\b|\bou\b|\(R\.').hasMatch(out)) {
            bad.add('${e.key}: $ref -> $out');
          }
        }
      }
    }
    expect(n, greaterThan(1000));
    expect(bad, isEmpty);
  });

  test('nomes do Tempo em vietnamita', () {
    String name(DateTime x, [CalendarRules? r]) =>
        dayOf(x, santoral, rules: r ?? romanRules, labels: labels).main.name;
    expect(name(d(2026, 12, 25)), 'Lễ Chúa Giáng Sinh');
    expect(name(d(2027, 1, 6)), 'Lễ Chúa Hiển Linh');
    expect(name(d(2027, 1, 11)), 'Thứ Hai Tuần I Thường Niên');
    expect(name(d(2026, 11, 15)), 'Chúa Nhật XXXIII Thường Niên');
    expect(name(d(2026, 11, 29)), 'Chúa Nhật I Mùa Vọng');
    expect(name(d(2026, 12, 18)), 'Thứ Sáu, ngày 18 tháng 12');
    expect(name(d(2026, 12, 2)), 'Thứ Tư Tuần I Mùa Vọng');
    expect(name(d(2027, 2, 14)), 'Chúa Nhật I Mùa Chay');
    expect(name(d(2027, 3, 22)), 'Thứ Hai Tuần Thánh');
    expect(name(d(2027, 2, 10)), 'Thứ Tư Lễ Tro');
    expect(name(d(2027, 2, 11)), 'Thứ Năm sau Lễ Tro');
    expect(name(d(2027, 2, 15)), 'Thứ Hai Tuần I Mùa Chay');
    expect(name(d(2027, 3, 29)), 'Thứ Hai trong Tuần Bát Nhật Phục Sinh');
    expect(name(d(2027, 4, 6)), 'Thứ Ba Tuần II Phục Sinh');
    expect(name(d(2027, 5, 2)), 'Chúa Nhật VI Phục Sinh');
    expect(name(d(2026, 12, 30)), 'Ngày thứ 6 trong Tuần Bát Nhật Giáng Sinh');
    expect(name(d(2027, 1, 3)), 'Chúa Nhật II sau Giáng Sinh');
    expect(name(d(2027, 1, 4)), 'Thứ Hai, ngày 4 tháng 1');
    expect(romanVi(34), 'XXXIV');
    expect(romanVi(9), 'IX');
  });

  test('VN: Hiển Linh, Thăng Thiên e Mình Máu Thánh no domingo', () {
    final vn = _rules('VN');
    String name(DateTime x) =>
        dayOf(x, santoral, rules: vn, labels: labels).main.name;
    // Lịch phụng vụ VN 2026 (Vatican News vi / gcatholic): 4/1, 17/5, 7/6.
    expect(name(d(2026, 1, 4)), 'Lễ Chúa Hiển Linh');
    expect(name(d(2026, 5, 17)), 'Lễ Chúa Thăng Thiên');
    expect(name(d(2026, 5, 14)), isNot('Lễ Chúa Thăng Thiên'));
    expect(name(d(2026, 6, 7)), 'Lễ Mình Máu Thánh Chúa Kitô');
    expect(name(d(2027, 1, 3)), 'Lễ Chúa Hiển Linh');
    expect(name(d(2027, 5, 9)), 'Lễ Chúa Thăng Thiên');
    expect(name(d(2027, 5, 30)), 'Lễ Mình Máu Thánh Chúa Kitô');
  });

  test('VN: os Mártires do Vietnã são solenidade em 24/11, com leituras', () {
    final vn = _rules('VN');
    for (final y in [2026, 2027, 2028, 2029]) {
      final day = dayOf(d(y, 11, 24), santoral, rules: vn, labels: labels);
      expect(
        day.main.id,
        'andrew_dung_lac_priest_and_companions_martyrs',
        reason: '$y',
      );
      expect(day.main.rank, Rank.solemnity, reason: '$y');
      expect(day.main.name, startsWith('Thánh Anrê Dũng Lạc'));
      final r = readingsFor(day, table)!;
      expect(r.map((x) => x.kind), contains(ReadingKind.second));
      expect(refVi(r.first.ref), '2 Mcb 7,1.20-23.27b-29');
    }
  });

  test('santoral_names cobre todos os ids', () {
    for (final e in santoral.entries) {
      expect(names[e.id]?.trim(), isNotEmpty, reason: e.id);
    }
  });

  test(
    'nenhum nome vazio ou estrangeiro de 2024 a 2032 em VN e ROMANO',
    () {
      var checked = 0;
      for (final code in ['VN', 'ROMANO']) {
        final rules = code == 'ROMANO' ? romanRules : _rules(code);
        for (
          var x = d(2024, 1, 1);
          x.year <= 2032;
          x = d(x.year, x.month, x.day + 1)
        ) {
          final a = dayOf(x, santoral, rules: rules, labels: labels);
          for (final c in [a.main, ...a.optional]) {
            expect(c.name.trim(), isNotEmpty, reason: '$code $x');
            expect(
              c.name,
              isNot(matches(_foreign)),
              reason: '$code $x ${c.id}: ${c.name}',
            );
            expect(c.name, isNot(contains('Aparecida')), reason: '$code $x');
          }
          checked++;
        }
      }
      expect(checked, greaterThan(2 * 3200));
    },
    timeout: const Timeout(Duration(minutes: 4)),
  );

  test('festa nacional não facultativa sempre com leituras, 2026-2030', () {
    final rules = _rules('VN');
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

  test('cada próprio do VN tem nome em português', () {
    final pt = _json('assets/conteudo/calendarios/nomes_pt.VN.json');
    for (final e in _json('assets/conteudo/calendarios/VN.json')['propio']
        as List) {
      expect(pt['VN.${e['id']}'], isNotNull, reason: e['id'] as String);
    }
  });

  test('leituras do dia e referências em vietnamita', () {
    for (final c in ['VN', 'ROMANO', 'US', null]) {
      expect(
        readingsUrlFor(AppLanguage.vi, c),
        'https://www.vaticannews.va/vi/loi-chua-hang-ngay.html',
      );
    }
    expect(readingRefFor(AppLanguage.vi, 'Jo 3,16-18'), 'Ga 3,16-18');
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
    await c.read(santoralNamesViProvider.future);
    return c;
  }

  test('app em vietnamita carrega o VN e mostra nomes em vietnamita', () async {
    final c = await container('vi', 'VN');
    final rules = c.read(calendarRulesProvider);
    expect(rules!.code, 'VN');
    final day = c.read(liturgicalDayProvider('2027-11-24'))!;
    expect(day.main.id, 'andrew_dung_lac_priest_and_companions_martyrs');
    expect(day.main.rank, Rank.solemnity);
    final readings = await c.read(readingsTableProvider.future);
    expect(readingsFor(day, readings), isNotEmpty);
    expect(
      c.read(liturgicalDayProvider('2027-01-11'))!.main.name,
      'Thứ Hai Tuần I Thường Niên',
    );
    final roman = await container('vi', 'ROMANO');
    expect(
      roman.read(liturgicalDayProvider('2027-12-08'))!.main.name,
      names['immaculate_conception_of_the_blessed_virgin_mary'],
    );
  });

  test('o cartão do santo bate com a festa própria do VN', () {
    final saints = parseSaints(
      File('assets/conteudo/vi/santos.json').readAsStringSync(),
    );
    final s = saints.forKey('VN.andrew_dung_lac_priest_and_companions_martyrs') ??
        saints.forDate(DateTime.utc(2027, 11, 24));
    expect(s!.name, startsWith('Thánh Anrê Dũng Lạc'));
  });
}
