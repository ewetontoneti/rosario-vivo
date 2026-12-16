import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/labels_en.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';
import 'package:rosario_vivo/features/liturgy/refs_en.dart';

import '../../helpers/app_harness.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

Map<String, List<Reading>> _readingsOf(List<String> files) {
  final all = <String, List<Reading>>{};
  for (final f in files) {
    all.addAll(parseReadings(File(f).readAsStringSync()));
  }
  return all;
}

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final names =
      (jsonDecode(
                File(
                  'assets/conteudo/en/santoral_names.json',
                ).readAsStringSync(),
              )
              as Map<String, dynamic>)
          .cast<String, String>();
  final table = _readingsOf([
    'assets/conteudo/leituras.json',
    'assets/conteudo/leituras_propias.json',
    'assets/conteudo/leituras_propias.en.json',
  ]);

  test('refEn_converts_books_and_separator', () {
    expect(refEn('Jo 3,16-18'), 'Jn 3:16-18');
    expect(refEn('At 2,1-11'), 'Acts 2:1-11');
    expect(refEn('Jn 3,1-10'), 'Jon 3:1-10');
    expect(refEn('Mt 18,1-5'), 'Mt 18:1-5');
    expect(refEn('Hab 1,12-2,4'), 'Hab 1:12-2:4');
    expect(refEn('Tb 1,3; 2,1a-8'), 'Tb 1:3; 2:1a-8');
    expect(refEn('1Cr 15,3-4.15-16; 16,1-2'), '1 Chr 15:3-4, 15-16; 16:1-2');
    expect(refEn('1Pd 2,4-9'), '1 Pt 2:4-9');
    expect(refEn('Tg 1,17-18'), 'Jas 1:17-18');
    expect(refEn('Ap 11,19a;12,1-6a.10ab'), 'Rv 11:19a; 12:1-6a, 10ab');
  });

  test('refEn_psalms_use_hebrew_numbering', () {
    expect(
      refEn('Sl 90(91),1-2.3-4.5-6.10-11 (R. 11)'),
      'Ps 91:1-2, 3-4, 5-6, 10-11 (R. 11)',
    );
    expect(refEn('Sl 18(19A),2-3.4-5 (R. 5a)'), 'Ps 19:2-3, 4-5 (R. 5a)');
    expect(
      refEn('Sl 24(25),4-5ab.8-9.10 e 14 (R. Lc 21,28)'),
      'Ps 25:4-5ab, 8-9, 10 and 14 (R. Lk 21:28)',
    );
    expect(
      refEn('Sl 144(145),10-11,12-13ab,17-18 (R. 12a)'),
      'Ps 145:10-11, 12-13ab, 17-18 (R. 12a)',
    );
    expect(
      refEn('Sl 149,1-2.3-4.5 e 6a e 9b (R. 4a)'),
      'Ps 149:1-2, 3-4, 5 and 6a and 9b (R. 4a)',
    );
    expect(
      refEn('Sl 41(42),2.3 e 42(43),3.4 (R. cf. Sl 41(42), 3a)'),
      'Ps 42:2, 3 and 43:3, 4 (R. cf. Ps 42:3a)',
    );
    expect(
      refEn('Sl 22(23),1-3.4.5.6 (R. 1 ou 4a)'),
      'Ps 23:1-3, 4, 5, 6 (R. 1 or 4a)',
    );
    // Segunda-feira da 1.ª semana da Quaresma: o USCCB dá "Psalm 19:8-10,15".
    expect(
      refEn('Sl 18(19),8.9.10.15 (R. Jo 6,63b)'),
      'Ps 19:8, 9, 10, 15 (R. Jn 6:63b)',
    );
  });

  test('every_reference_converts_without_unknown_book', () {
    final bad = <String>[];
    for (final e in table.entries) {
      for (final r in e.value) {
        for (final ref in [r.ref, ?r.shortRef]) {
          final en = refEn(ref);
          final book = RegExp(
            r'^(\d )?[A-Za-z]+',
          ).firstMatch(en.replaceFirst(RegExp(r'^or\s+'), ''))?.group(0);
          if (!englishBookAbbreviations.contains(book) ||
              RegExp(r'\d[(\[]\d|\d,\d|\bSl\b|\bou\b').hasMatch(en) ||
              en.contains(RegExp(r'\d e \d'))) {
            bad.add('${e.key}: $ref -> $en');
          }
        }
      }
    }
    expect(bad, isEmpty);
  });

  test('en_labels_basic_names', () {
    const l = EnLabels();
    final t = dayOf(d(2026, 12, 25), santoral, labels: l);
    expect(
      l.temporal('christmas', t.time, d(2026, 12, 25)),
      'The Nativity of the Lord',
    );
    expect(t.main.name, 'The Nativity of the Lord');
    expect(
      dayOf(d(2027, 1, 3), santoral, labels: l).main.name,
      'The Epiphany of the Lord',
    );
    expect(
      dayOf(d(2027, 1, 11), santoral, labels: l).main.name,
      'Monday of the First Week in Ordinary Time',
    );
  });

  test('santoral_names_cover_all_ids', () {
    for (final e in santoral.entries) {
      expect(names[e.id]?.trim(), isNotEmpty, reason: e.id);
    }
    expect(names['mary_mother_of_the_church'], isNotNull);
    expect(names['immaculate_heart_of_mary'], isNotNull);
  });

  test('en_labels_name_every_day_2024_2032', () {
    final en = EnLabels(names);
    var checked = 0;
    for (
      var x = d(2024, 1, 1);
      x.year <= 2032;
      x = d(x.year, x.month, x.day + 1)
    ) {
      final a = dayOf(x, santoral, rules: romanRules, labels: en);
      expect(a.main.name.trim(), isNotEmpty, reason: '$x');
      // Nenhum nome em português: os do santoral vêm todos do inglês.
      expect(a.main.name, isNot(matches(RegExp(r'São |Santa |Nossa '))));
      for (final o in a.optional) {
        expect(o.name.trim(), isNotEmpty, reason: '$x');
      }
      checked++;
    }
    expect(checked, greaterThan(2900));
  });

  test('roman_en_every_day_has_readings', () {
    final missing = <String>[];
    for (
      var x = d(2026, 1, 1);
      x.year <= 2030;
      x = d(x.year, x.month, x.day + 1)
    ) {
      final day = dayOf(
        x,
        santoral,
        rules: romanRules,
        labels: EnLabels(names),
      );
      if (readingsFor(day, table) == null) missing.add('$x ${day.readingsKey}');
    }
    expect(missing, isEmpty);
  });

  test('readings_url_per_language_and_country', () {
    expect(
      readingsUrlFor(AppLanguage.en, 'US'),
      'https://bible.usccb.org/daily-bible-reading',
    );
    for (final c in ['GB', 'PH', 'ROMANO', null]) {
      expect(
        readingsUrlFor(AppLanguage.en, c),
        'https://www.vaticannews.va/en/word-of-the-day.html',
      );
    }
    expect(readingRefFor(AppLanguage.en, 'Jo 3,16-18'), 'Jn 3:16-18');
    expect(readingRefFor(AppLanguage.pt, 'Jo 3,16-18'), 'Jo 3,16-18');
    expect(readingRefFor(AppLanguage.es, 'Jo 3,16-18'), 'Jn 3, 16-18');
  });

  Future<ProviderContainer> container(String country) async {
    final c = ProviderContainer(
      overrides: await testOverrides(
        prefs: {'pref.language': 'en', 'pref.calendarCountry': country},
      ),
    );
    addTearDown(c.dispose);
    await c.read(santoralProvider.future);
    await c.read(rulesByCodeProvider.future);
    await c.read(santoralNamesEnProvider.future);
    await c.read(usNamesEnProvider.future);
    return c;
  }

  test('app in English with the US calendar uses English names', () async {
    final c = await container('US');
    expect(
      c.read(liturgicalDayProvider('2026-12-12'))!.main.name,
      'Our Lady of Guadalupe',
    );
    final may = c.read(liturgicalDayProvider('2027-05-10'))!;
    expect(
      may.optional.map((x) => x.name),
      contains('Saint Damien de Veuster, Priest'),
    );
    expect(
      c.read(liturgicalDayProvider('2026-01-05'))!.main.name,
      'Saint John Neumann, Bishop',
    );
  });

  test('app in English with the Philippines calendar', () async {
    final c = await container('PH');
    expect(
      c.read(liturgicalDayProvider('2026-09-28'))!.main.name,
      'Saint Lorenzo Ruiz and Companions, Martyrs',
    );
    expect(
      c.read(liturgicalDayProvider('2026-12-25'))!.main.name,
      'The Nativity of the Lord',
    );
    final table = await c.read(readingsTableProvider.future);
    final day = c.read(liturgicalDayProvider('2026-09-28'))!;
    expect(readingsFor(day, table), isNotNull);
  });
}
