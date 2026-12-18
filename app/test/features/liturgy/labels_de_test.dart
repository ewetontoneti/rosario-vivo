import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/labels_de.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';
import 'package:rosario_vivo/features/liturgy/calendar.dart';
import 'package:rosario_vivo/features/liturgy/refs_de.dart';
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

Map<String, String> _names(String path) =>
    (_json(path)['nomes'] as Map<String, dynamic>).cast<String, String>();

CalendarRules _rules(String code) => rulesFromJson(
  File('assets/conteudo/calendarios/$code.json').readAsStringSync(),
);

/// Marcas de nomes em francês, português, inglês, italiano ou polonês.
final _foreign = RegExp(
  r'\b(Saint|Sainte|Notre|Dame|Bienheureux|Bienheureuse|São|Nossa|Beato|Our Lady|Blessed|Domenica|San|Santa(?! Maria Maggiore)|Santo|Nuestra Señora|Madonna|Najświętsza)\b|Św\.|\bSt\.(?! (Peter|Paul)\b)',
  unicode: true,
);

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final names = _json(
    'assets/conteudo/de/santoral_names.json',
  ).cast<String, String>();
  final chNames = _names('assets/conteudo/calendarios/CH.de.names.json');
  final luNames = _names('assets/conteudo/calendarios/LU.de.names.json');
  final table = _readingsOf(_readingFiles);
  final de = DeLabels(names);
  const german = ['DE', 'AT', 'LI'];

  /// Rótulos como o app monta: santoral mais os nomes de CH ou LU.
  DeLabels labelsFor(String code) => DeLabels({
    ...names,
    if (code == 'CH') ...chNames,
    if (code == 'LU') ...luNames,
  });

  test('refDe_converts_books_like_the_Einheitsuebersetzung', () {
    expect(refDe('Jo 3,16-18'), 'Joh 3,16-18');
    expect(refDe('At 2,1-11'), 'Apg 2,1-11');
    expect(refDe('Rm 8,31b-39'), 'Röm 8,31b-39');
    expect(refDe('Lc 1,26-38'), 'Lk 1,26-38');
    expect(refDe('Mc 16,15-20'), 'Mk 16,15-20');
    expect(refDe('Mt 1,1-17'), 'Mt 1,1-17');
    expect(refDe('Gn 49,2.8-10'), 'Gen 49,2.8-10');
    expect(refDe('Dt 6,4-9'), 'Dtn 6,4-9');
    expect(refDe('Ap 11,19a; 12,1-6a.10ab'), 'Offb 11,19a; 12,1-6a.10ab');
    expect(refDe('1Cor 7,25-35'), '1 Kor 7,25-35');
    expect(refDe('1 Jo 4,7-16'), '1 Joh 4,7-16');
    expect(refDe('1Sm 3,3-10.19'), '1 Sam 3,3-10.19');
    expect(refDe('1Pd 2,4-9'), '1 Petr 2,4-9');
    expect(refDe('1Ts 5,16-24'), '1 Thess 5,16-24');
    expect(refDe('Hb 4,14-16'), 'Hebr 4,14-16');
    expect(refDe('Tg 1,17-18'), 'Jak 1,17-18');
    expect(refDe('Sb 3,1-9'), 'Weish 3,1-9');
    expect(refDe('Eclo 3,2-6.12-14'), 'Sir 3,2-6.12-14');
    expect(refDe('Ecl 1,2; 2,21-23'), 'Koh 1,2; 2,21-23');
    expect(refDe('Is 7,10-14'), 'Jes 7,10-14');
    expect(refDe('Jr 1,4-10'), 'Jer 1,4-10');
    expect(refDe('Ef 1,3-6'), 'Eph 1,3-6');
    expect(refDe('Fl 3,8-14'), 'Phil 3,8-14');
    expect(refDe('Cl 1,12-16'), 'Kol 1,12-16');
    expect(refDe('Gl 4,4-7'), 'Gal 4,4-7');
    expect(refDe('Jn 3,1-10'), 'Jona 3,1-10');
    expect(refDe('Jl 2,12-18'), 'Joël 2,12-18');
    expect(refDe('Jó 19,1.23-27a'), 'Ijob 19,1.23-27a');
    expect(refDe('Pr 8,22-35'), 'Spr 8,22-35');
    expect(refDe('Ez 47,1-2.8-9.12'), 'Ez 47,1-2.8-9.12');
    expect(refDe('Ex 24,3-8'), 'Ex 24,3-8');
    expect(
      refDe('Mt 1,16.18-21.24a ou Lc 2,41-51'),
      'Mt 1,16.18-21.24a oder Lk 2,41-51',
    );
    expect(refDe('Ap 12,10-12a e 13,1'), 'Offb 12,10-12a und 13,1');
  });

  test('refDe_psalms_use_the_hebrew_number_of_the_German_lectionary', () {
    // Schott (Beuron), 17/12/2026: "Ps 72 (71)"; Direktorium Köln 2026:
    // "Ps 117 (116)". A CNBB escreve "Sl 71(72)": fica o número hebraico.
    expect(
      refDe('Sl 71(72),1-2.3-4.7-8.17 (R. 7)'),
      'Ps 72,1-2.3-4.7-8.17 (Kv 7)',
    );
    expect(
      refDe('Sl 22(23),1-3a.3b-4.5.6 (R. 1)'),
      'Ps 23,1-3a.3b-4.5.6 (Kv 1)',
    );
    expect(refDe('Sl 113A(114),1-2.3-4'), 'Ps 114,1-2.3-4');
    expect(refDe('Sl 149,1-2.3-4'), 'Ps 149,1-2.3-4');
    expect(refDe('Sl 116(117),1.2 (R. Mc 16,15)'), 'Ps 117,1.2 (Kv Mk 16,15)');
    expect(
      refDe('Sl 24(25),4-5ab.8-9.10 e 14 (R. Lc 21,28)'),
      'Ps 25,4-5ab.8-9.10 und 14 (Kv Lk 21,28)',
    );
  });

  test('every_reference_of_all_data_converts_without_unknown_book', () {
    final bad = <String>[];
    var n = 0;
    for (final e in table.entries) {
      for (final r in e.value) {
        for (final ref in [r.ref, ?r.shortRef]) {
          final out = refDe(ref);
          n++;
          final book = RegExp(
            r'^(\d )?[A-ZÄÖÜ][A-Za-zäöüëÄÖÜ]*',
          ).firstMatch(out.replaceFirst(RegExp(r'^oder\s+'), ''))?.group(0);
          if (!germanBookAbbreviations.contains(book) ||
              RegExp(r'\d[(\[]\d|\bSl\b|\bou\b|\(R\.').hasMatch(out)) {
            bad.add('${e.key}: $ref -> $out');
          }
        }
      }
    }
    expect(n, greaterThan(1000));
    expect(bad, isEmpty);
  });

  test('de_labels_basic_names', () {
    const l = DeLabels();
    String name(DateTime x, [CalendarRules? r]) =>
        dayOf(x, santoral, rules: r ?? romanRules, labels: l).main.name;
    expect(name(d(2026, 12, 25)), 'Weihnachten (Geburt des Herrn)');
    expect(name(d(2027, 1, 6)), 'Erscheinung des Herrn');
    expect(name(d(2027, 1, 11)), 'Montag der 1. Woche im Jahreskreis');
    expect(name(d(2026, 11, 15)), '33. Sonntag im Jahreskreis');
    expect(name(d(2026, 11, 29)), '1. Adventssonntag');
    expect(name(d(2026, 12, 18)), 'Freitag, 18. Dezember');
    expect(name(d(2026, 12, 8)), isNot(contains('Montag')));
    expect(name(d(2026, 12, 2)), 'Mittwoch der 1. Adventswoche');
    expect(name(d(2027, 2, 14)), '1. Fastensonntag');
    expect(name(d(2027, 3, 22)), 'Montag der Karwoche');
    expect(name(d(2027, 2, 10)), 'Aschermittwoch');
    expect(name(d(2027, 2, 11)), 'Donnerstag nach Aschermittwoch');
    expect(name(d(2027, 2, 15)), 'Montag der 1. Woche der Fastenzeit');
    expect(name(d(2027, 3, 29)), 'Ostermontag');
    expect(name(d(2027, 3, 30)), 'Dienstag der Osteroktav');
    expect(name(d(2027, 4, 6)), 'Dienstag der 2. Woche der Osterzeit');
    expect(name(d(2027, 5, 2)), '6. Sonntag der Osterzeit');
    expect(name(d(2026, 12, 30)), '6. Tag der Weihnachtsoktav');
    expect(name(d(2027, 1, 3)), '2. Sonntag nach Weihnachten');
    expect(name(d(2027, 1, 4)), 'Montag, 4. Januar');
    expect(name(d(2027, 1, 7)), 'Donnerstag, 7. Januar');
    final de0 = _rules('DE');
    expect(name(d(2027, 5, 6), de0), 'Christi Himmelfahrt');
    expect(name(d(2027, 5, 27), de0), startsWith('Fronleichnam'));
  });

  test('santoral_names_cover_all_ids', () {
    for (final e in santoral.entries) {
      expect(names[e.id]?.trim(), isNotEmpty, reason: e.id);
    }
  });

  test(
    'de_labels_name_every_day_2024_2032_in_DE_AT_LI_CH_LU_and_ROMANO',
    () {
      var checked = 0;
      for (final code in [...german, 'CH', 'LU', 'ROMANO']) {
        final rules = code == 'ROMANO' ? romanRules : _rules(code);
        final labels = labelsFor(code);
        for (
          var x = d(2024, 1, 1);
          x.year <= 2032;
          x = d(x.year, x.month, x.day + 1)
        ) {
          final a = dayOf(x, santoral, rules: rules, labels: labels);
          expect(a.main.name.trim(), isNotEmpty, reason: '$code $x');
          for (final c in [a.main, ...a.optional]) {
            expect(c.name.trim(), isNotEmpty, reason: '$code $x');
            // Nenhum nome em francês, português, inglês, italiano ou polonês.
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
      expect(checked, greaterThan(6 * 3200));
    },
    timeout: const Timeout(Duration(minutes: 4)),
  );

  test('every_proper_id_of_DE_AT_LI_CH_LU_has_a_german_name', () {
    for (final code in [...german, 'CH', 'LU']) {
      final proper =
          _json('assets/conteudo/calendarios/$code.json')['propio'] as List;
      expect(proper, isNotEmpty);
      final l = labelsFor(code);
      for (final e in proper) {
        final id = e['id'] as String;
        final n = l.saint(id, e['nombre'] as String);
        expect(n.trim(), isNotEmpty, reason: '$code $id');
        expect(n, isNot(matches(_foreign)), reason: '$code $id: $n');
        if (code == 'CH') expect(chNames[id], isNotNull, reason: id);
        if (code == 'LU') expect(luNames[id], isNotNull, reason: id);
      }
    }
  });

  test('no_aparecida_on_12_10_in_DE_AT_LI_CH_LU', () {
    for (final code in [...german, 'CH', 'LU', 'ROMANO']) {
      final rules = code == 'ROMANO' ? romanRules : _rules(code);
      for (final y in [2026, 2027, 2028, 2029, 2030]) {
        final l = dayOf(
          d(y, 10, 12),
          santoral,
          rules: rules,
          labels: labelsFor(code),
        );
        final ids = [l.main.id, ...l.optional.map((c) => c.id)];
        expect(ids.where((i) => i.contains('aparecida')), isEmpty);
        expect(
          [
            l.main.name,
            ...l.optional.map((c) => c.name),
          ].where((n) => n.contains('Aparecida')),
          isEmpty,
          reason: '$code $y',
        );
      }
    }
  });

  test('national_feasts_have_own_readings', () {
    for (final code in german) {
      for (final e in _rules(code).proper) {
        if (e.grade != 'solenidade' && e.grade != 'festa') continue;
        final kinds = table[e.readingKey]?.map((l) => l.kind).toSet();
        expect(kinds, contains(ReadingKind.gospel), reason: '$code ${e.id}');
        expect(kinds, contains(ReadingKind.first), reason: '$code ${e.id}');
      }
    }
  });

  test('own_psalms_of_DE_have_the_hebrew_number_after_the_greek_one', () {
    final own = _readingsOf(['assets/conteudo/leituras_propias.de.json']);
    var psalms = 0;
    for (final e in own.entries) {
      for (final r in e.value.where((r) => r.kind == ReadingKind.psalm)) {
        final m = RegExp(r'^Sl (\d+)[AB]?\((\d+)\)').firstMatch(r.ref);
        if (m == null) continue;
        psalms++;
        expect(
          int.parse(m[2]!),
          int.parse(m[1]!) + 1,
          reason: '${e.key} ${r.ref}',
        );
        expect(refDe(r.ref), startsWith('Ps ${m[2]},'), reason: r.ref);
      }
    }
    expect(psalms, greaterThanOrEqualTo(8));
  });

  test('national_feast_is_never_without_readings_2026_2030', () {
    final falhas = <String>[];
    var festas = 0;
    for (final code in german) {
      final rules = _rules(code);
      final own = {
        for (final e in rules.proper)
          if (e.grade == 'solenidade' || e.grade == 'festa') e.id,
      };
      for (
        var x = d(2026, 1, 1);
        !x.isAfter(d(2030, 12, 31));
        x = d(x.year, x.month, x.day + 1)
      ) {
        final l = dayOf(x, santoral, rules: rules, labels: labelsFor(code));
        final t = readingsFor(l, table);
        if (t == null || t.isEmpty) {
          falhas.add('$code ${x.toIso8601String().substring(0, 10)}');
        }
        if (own.contains(l.main.id)) festas++;
      }
    }
    expect(festas, greaterThan(80));
    expect(falhas, isEmpty);
  });

  test('german_readings_url_and_refs', () {
    for (final c in ['DE', 'AT', 'LI', 'CH', 'LU', 'ROMANO', null]) {
      expect(
        readingsUrlFor(AppLanguage.de, c),
        'https://schott.erzabtei-beuron.de/',
      );
    }
    expect(readingRefFor(AppLanguage.de, 'Jo 3,16-18'), 'Joh 3,16-18');
    expect(readingRefFor(AppLanguage.pl, 'Jo 3,16-18'), 'J 3,16-18');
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
    await c.read(santoralNamesDeProvider.future);
    await c.read(chNamesDeProvider.future);
    await c.read(luNamesDeProvider.future);
    return c;
  }

  test('app in German loads DE, AT and LI (not null, not Roman)', () async {
    for (final code in german) {
      final c = await container('de', code);
      final rules = c.read(calendarRulesProvider);
      expect(rules, isNotNull, reason: code);
      expect(rules!.code, code);
      expect(rules.proper.length, greaterThan(40));
    }
    final c = await container('de', 'DE');
    final day = c.read(liturgicalDayProvider('2027-02-24'))!;
    expect(day.main.id, 'matthias_apostle');
    expect(day.main.rank, Rank.feast);
    expect(day.main.name, 'Hl. Matthias, Apostel');
    final readings = await c.read(readingsTableProvider.future);
    expect(readingsFor(day, readings), isNotEmpty);
    // Dia comum: nome do Tempo em alemão.
    expect(
      c.read(liturgicalDayProvider('2027-01-11'))!.main.name,
      'Montag der 1. Woche im Jahreskreis',
    );
    // Calendário romano com o app em alemão: nomes do santoral em alemão.
    final roman = await container('de', 'ROMANO');
    expect(
      roman.read(liturgicalDayProvider('2027-12-08'))!.main.name,
      names['immaculate_conception_of_the_blessed_virgin_mary'],
    );
  });

  test(
    'app in German in Switzerland and Luxembourg uses German names',
    () async {
      final ch = await container('de', 'CH');
      final niklaus = ch.read(liturgicalDayProvider('2027-09-25'))!;
      expect(niklaus.main.id, 'nicholas_of_flue_hermit');
      expect(niklaus.main.name, chNames['nicholas_of_flue_hermit']);
      expect(niklaus.main.name, isNot(matches(_foreign)));
      final lu = await container('de', 'LU');
      final will = lu.read(liturgicalDayProvider('2026-11-07'))!;
      expect(will.main.id, 'willibrord_of_utrecht_bishop');
      expect(will.main.name, luNames['willibrord_of_utrecht_bishop']);
      // O francês na Suíça segue como antes (nome em francês do CH.json).
      final fr = await container('fr', 'CH');
      await fr.read(santoralNamesFrProvider.future);
      expect(
        fr.read(liturgicalDayProvider('2027-09-25'))!.main.name,
        isNot(chNames['nicholas_of_flue_hermit']),
      );
    },
  );

  test('de_saint_card_matches_proper_celebration_of_the_country', () async {
    final saints = parseSaints(
      File('assets/conteudo/de/santos.json').readAsStringSync(),
    );
    String head(String n) => n.split(',').first.trim();
    for (final code in ['DE', 'AT', 'LI', 'CH', 'LU']) {
      final c = await container('de', code);
      final propio = {
        for (final p
            in (_json('assets/conteudo/calendarios/$code.json')['propio']
                    as List)
                .cast<Map<String, dynamic>>())
          p['id'] as String,
      };
      var checked = 0;
      for (var i = 0; i < 365; i++) {
        final date = DateTime.utc(2027, 1, 1).add(Duration(days: i));
        final key =
            '2027-${date.month.toString().padLeft(2, '0')}-'
            '${date.day.toString().padLeft(2, '0')}';
        final main = c.read(liturgicalDayProvider(key))!.main;
        if (main.rank == Rank.weekday ||
            main.rank == Rank.sunday ||
            main.rank == Rank.optionalMemorial ||
            !propio.contains(main.id)) {
          continue;
        }
        final saint = saints.forKey('$code.${main.id}') ?? saints.forDate(date);
        final a = head(saint!.name);
        final b = head(main.name);
        expect(
          a.startsWith(b) || b.startsWith(a),
          isTrue,
          reason: '$code $key: ${saint.name} != ${main.name}',
        );
        checked++;
      }
      expect(checked, greaterThanOrEqualTo(2), reason: code);
    }
  });

  test('de_saint_of_day_label_is_neutral', () {
    final arb = _json('lib/l10n/app_de.arb');
    expect(arb['saintOfDay'], 'Heilige des Tages');
  });

  test('de_calendar_picker_offers_DE_AT_LI', () {
    expect(kGermanCountries, {'DE', 'AT', 'LI'});
  });
}
