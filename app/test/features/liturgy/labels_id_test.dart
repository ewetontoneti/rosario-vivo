import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/labels_id.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';
import 'package:rosario_vivo/features/liturgy/refs_id.dart';
import 'package:rosario_vivo/features/prayers/prayers_content.dart';

import '../../helpers/app_harness.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

/// Todos os arquivos de leituras (o app soma os de todos os idiomas).
List<String> _readingFiles() => [
  'assets/conteudo/leituras.json',
  'assets/conteudo/leituras_propias.json',
  ...Directory('assets/conteudo')
      .listSync()
      .map((f) => f.path.replaceAll(r'\', '/'))
      .where((p) => RegExp(r'leituras_propias\.[A-Za-z_]+\.json$').hasMatch(p))
      .toList()
    ..sort(),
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

/// Marcas de nomes em português, inglês, francês, espanhol, italiano,
/// alemão ou polonês.
final _foreign = RegExp(
  r'\b(Saint|Sainte|Notre|Dame|Bienheureux|São|Nossa|Senhora|Our Lady|Blessed|Sunday|Week|Domenica|Nuestra|Señora|Madonna|Hl\.|Heilige|Święt\w*)\b|Św\.|\bSt\.',
  unicode: true,
);

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final names = _json(
    'assets/conteudo/id/santoral_names.json',
  ).cast<String, String>();
  final table = _readingsOf(_readingFiles());
  final labels = IdLabels(names);

  test('refId_converts_books_like_the_Indonesian_Catholic_Bible', () {
    expect(refId('Jo 3,16-18'), 'Yoh 3:16-18');
    expect(refId('At 2,1-11'), 'Kis 2:1-11');
    expect(refId('Rm 8,31b-39'), 'Rm 8:31b-39');
    expect(refId('Lc 1,26-38'), 'Luk 1:26-38');
    expect(refId('Mc 16,15-20'), 'Mrk 16:15-20');
    expect(refId('Mt 1,1-17'), 'Mat 1:1-17');
    expect(refId('Gn 49,2.8-10'), 'Kej 49:2.8-10');
    expect(refId('Dt 6,4-9'), 'Ul 6:4-9');
    expect(refId('Ap 11,19a; 12,1-6a.10ab'), 'Why 11:19a; 12:1-6a.10ab');
    expect(refId('1Cor 7,25-35'), '1Kor 7:25-35');
    expect(refId('1 Jo 4,7-16'), '1Yoh 4:7-16');
    expect(refId('1Sm 3,3-10.19'), '1Sam 3:3-10.19');
    expect(refId('1Pd 2,4-9'), '1Ptr 2:4-9');
    expect(refId('Hb 4,14-16'), 'Ibr 4:14-16');
    expect(refId('Tg 1,17-18'), 'Yak 1:17-18');
    expect(refId('Sb 3,1-9'), 'Keb 3:1-9');
    expect(refId('Eclo 3,2-6.12-14'), 'Sir 3:2-6.12-14');
    expect(refId('Ecl 1,2; 2,21-23'), 'Pkh 1:2; 2:21-23');
    expect(refId('Is 7,10-14'), 'Yes 7:10-14');
    expect(refId('Jr 1,4-10'), 'Yer 1:4-10');
    expect(refId('Fl 3,8-14'), 'Flp 3:8-14');
    expect(refId('Jn 3,1-10'), 'Yun 3:1-10');
    expect(refId('Jl 2,12-18'), 'Yl 2:12-18');
    expect(refId('Jó 19,1.23-27a'), 'Ayb 19:1.23-27a');
    expect(refId('Ez 47,1-2.8-9.12'), 'Yeh 47:1-2.8-9.12');
    expect(refId('Mt 9,35–10,1.6-8'), 'Mat 9:35–10:1.6-8');
    expect(
      refId('Mt 1,16.18-21.24a ou Lc 2,41-51'),
      'Mat 1:16.18-21.24a atau Luk 2:41-51',
    );
    expect(refId('Ap 12,10-12a e 13,1'), 'Why 12:10-12a dan 13:1');
  });

  test('refId_psalms_use_the_hebrew_number_of_the_Alkitab', () {
    // Iman Katolik, 17/12/2026: "Mzm 72:1-2,3-4ab,7-8,17"; 3/12/2026:
    // "Mzm 117:1.2". A CNBB escreve "Sl 71(72)": fica o número hebraico.
    expect(
      refId('Sl 71(72),1-2.3-4ab.7-8.17 (R. 7)'),
      'Mzm 72:1-2.3-4ab.7-8.17 (Ref. 7)',
    );
    expect(refId('Sl 22(23),1-3a.3b-4.5.6'), 'Mzm 23:1-3a.3b-4.5.6');
    expect(refId('Sl 113A(114),1-2.3-4'), 'Mzm 114:1-2.3-4');
    expect(refId('Sl 149,1-2.3-4'), 'Mzm 149:1-2.3-4');
    expect(refId('Sl 116(117),1.2 (R. Mc 16,15)'), 'Mzm 117:1.2 (Ref. Mrk 16:15)');
    expect(
      refId('Sl 24(25),4-5ab.8-9.10 e 14 (R. Lc 21,28)'),
      'Mzm 25:4-5ab.8-9.10 dan 14 (Ref. Luk 21:28)',
    );
  });

  test('every_reference_of_all_data_converts_without_unknown_book', () {
    final bad = <String>[];
    var n = 0;
    final book = RegExp(r'^\d?[A-Z][a-z]*');
    for (final e in table.entries) {
      for (final r in e.value) {
        for (final ref in [r.ref, ?r.shortRef]) {
          final out = refId(ref);
          n++;
          final b = book
              .firstMatch(out.replaceFirst(RegExp(r'^(atau|bdk\.)\s+'), ''))
              ?.group(0);
          if (!indonesianBookAbbreviations.contains(b) ||
              RegExp(
                r'\d[(\[]\d|\bSl\b|\bou\b|\(R\.|\d,\d',
              ).hasMatch(out)) {
            bad.add('${e.key}: $ref -> $out');
          }
        }
      }
    }
    expect(n, greaterThan(1000));
    expect(bad, isEmpty);
  });

  test('id_labels_basic_names', () {
    String name(DateTime x, [CalendarRules? r]) =>
        dayOf(x, santoral, rules: r ?? romanRules, labels: labels).main.name;
    expect(name(d(2026, 12, 25)), 'Hari Raya Natal');
    expect(name(d(2027, 1, 6)), 'Hari Raya Penampakan Tuhan');
    expect(name(d(2027, 1, 11)), 'Senin Pekan Biasa I');
    expect(name(d(2026, 11, 15)), 'Hari Minggu Biasa XXXIII');
    expect(name(d(2026, 11, 29)), 'Hari Minggu Adven I');
    expect(name(d(2026, 12, 18)), 'Jumat, 18 Desember');
    expect(name(d(2026, 12, 2)), 'Rabu Pekan Adven I');
    expect(name(d(2027, 2, 14)), 'Hari Minggu Prapaskah I');
    expect(name(d(2027, 3, 22)), 'Senin dalam Pekan Suci');
    expect(name(d(2027, 2, 10)), 'Rabu Abu');
    expect(name(d(2027, 2, 11)), 'Kamis sesudah Rabu Abu');
    expect(name(d(2027, 2, 15)), 'Senin Pekan Prapaskah I');
    expect(name(d(2027, 3, 29)), 'Senin dalam Oktaf Paskah');
    expect(name(d(2027, 4, 6)), 'Selasa Pekan Paskah II');
    expect(name(d(2027, 5, 2)), 'Hari Minggu Paskah VI');
    expect(name(d(2026, 12, 30)), 'Hari Keenam dalam Oktaf Natal');
    expect(name(d(2027, 1, 3)), 'Hari Minggu II sesudah Natal');
    expect(name(d(2027, 1, 4)), 'Senin, 4 Januari');
    expect(IdLabels.roman(34), 'XXXIV');
    expect(IdLabels.roman(19), 'XIX');
  });

  test('indonesian_calendar_rules_epiphany_ascension_corpus', () {
    final id = _rules('ID');
    String name(DateTime x) =>
        dayOf(x, santoral, rules: id, labels: labels).main.name;
    // Epifania no domingo entre 2 e 8 de janeiro (2027: dia 3).
    expect(name(d(2027, 1, 3)), 'Hari Raya Penampakan Tuhan');
    expect(name(d(2027, 1, 6)), isNot('Hari Raya Penampakan Tuhan'));
    // Ascensão na quinta-feira; Corpus Christi no domingo.
    expect(name(d(2027, 5, 6)), 'Hari Raya Kenaikan Tuhan');
    expect(name(d(2027, 5, 30)), 'Hari Raya Tubuh dan Darah Kristus');
    expect(name(d(2027, 8, 17)), 'Hari Raya Kemerdekaan Republik Indonesia');
    expect(name(d(2026, 12, 3)), 'Santo Fransiskus Xaverius, imam');
    expect(
      dayOf(d(2026, 12, 3), santoral, rules: id, labels: labels).main.rank,
      Rank.feast,
    );
    expect(name(d(2026, 12, 1)), startsWith('Beato Dionisius dan Redemptus'));
  });

  test('santoral_names_cover_all_ids', () {
    for (final e in santoral.entries) {
      expect(names[e.id]?.trim(), isNotEmpty, reason: e.id);
    }
  });

  test('id_labels_name_every_day_2024_2032_in_ID_and_ROMANO', () {
    var checked = 0;
    for (final code in ['ID', 'ROMANO']) {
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
  }, timeout: const Timeout(Duration(minutes: 4)));

  test('every_proper_id_of_ID_has_indonesian_and_portuguese_names', () {
    final proper = _json('assets/conteudo/calendarios/ID.json')['propio'] as List;
    final pt = _json('assets/conteudo/calendarios/nomes_pt.ID.json');
    expect(proper, hasLength(3));
    for (final e in proper) {
      final id = e['id'] as String;
      final n = labels.saint(id, e['nombre'] as String);
      expect(n, isNot(matches(_foreign)), reason: id);
      expect(pt['ID.$id'], isNotNull, reason: id);
    }
  });

  test('national_feasts_are_never_without_readings_2026_2030', () {
    final rules = _rules('ID');
    final falhas = <String>[];
    var festas = 0;
    for (final e in rules.proper) {
      if (e.grade != 'solenidade' && e.grade != 'festa') continue;
      final kinds = table[e.readingKey]?.map((l) => l.kind).toSet();
      expect(kinds, contains(ReadingKind.gospel), reason: e.id);
      expect(kinds, contains(ReadingKind.first), reason: e.id);
    }
    for (
      var x = d(2026, 1, 1);
      !x.isAfter(d(2030, 12, 31));
      x = d(x.year, x.month, x.day + 1)
    ) {
      final l = dayOf(x, santoral, rules: rules, labels: labels);
      final t = readingsFor(l, table);
      if (t == null || t.isEmpty) falhas.add('$x');
      if (l.main.id == 'indonesia_independence_day' ||
          l.main.id == 'francis_xavier_priest') {
        festas++;
      }
    }
    expect(festas, greaterThanOrEqualTo(9));
    expect(falhas, isEmpty);
  });

  test('indonesian_readings_url_and_refs', () {
    for (final c in ['ID', 'ROMANO', null]) {
      expect(
        readingsUrlFor(AppLanguage.id, c),
        'https://www.imankatolik.or.id/kalender.php',
      );
    }
    expect(readingRefFor(AppLanguage.id, 'Jo 3,16-18'), 'Yoh 3:16-18');
  });

  Future<ProviderContainer> container(String country) async {
    final c = ProviderContainer(
      overrides: await testOverrides(
        prefs: {'pref.language': 'id', 'pref.calendarCountry': country},
      ),
    );
    addTearDown(c.dispose);
    await c.read(santoralProvider.future);
    await c.read(rulesByCodeProvider.future);
    await c.read(santoralNamesIdProvider.future);
    return c;
  }

  test('app in Indonesian loads the ID calendar with its own names', () async {
    final c = await container('ID');
    final rules = c.read(calendarRulesProvider)!;
    expect(rules.code, 'ID');
    final day = c.read(liturgicalDayProvider('2027-08-17'))!;
    expect(day.main.id, 'indonesia_independence_day');
    expect(day.main.rank, Rank.solemnity);
    final readings = await c.read(readingsTableProvider.future);
    expect(readingsFor(day, readings), hasLength(4));
    expect(
      c.read(liturgicalDayProvider('2027-01-11'))!.main.name,
      'Senin Pekan Biasa I',
    );
    final roman = await container('ROMANO');
    expect(
      roman.read(liturgicalDayProvider('2027-12-08'))!.main.name,
      names['immaculate_conception_of_the_blessed_virgin_mary'],
    );
  });

  test('id_saint_card_texts_exist_for_the_proper_of_ID', () {
    final saints = parseSaints(
      File('assets/conteudo/id/santos.json').readAsStringSync(),
    );
    final proper = _json('assets/conteudo/calendarios/ID.json')['propio'] as List;
    for (final e in proper) {
      final s = saints.forKey('ID.${e['id']}');
      expect(s, isNotNull, reason: '${e['id']}');
      expect(
        s!.name.split(',').first,
        (e['nombre'] as String).split(',').first,
      );
    }
  });
}
