import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/labels_pl.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';
import 'package:rosario_vivo/features/liturgy/refs_pl.dart';

import '../../helpers/app_harness.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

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

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final names = _json(
    'assets/conteudo/pl/santoral_names.json',
  ).cast<String, String>();
  final table = _readingsOf([
    'assets/conteudo/leituras.json',
    'assets/conteudo/leituras_propias.json',
    'assets/conteudo/leituras_propias.en.json',
    'assets/conteudo/leituras_propias.pt_PT.json',
    'assets/conteudo/leituras_propias.fr.json',
    'assets/conteudo/leituras_propias.it.json',
    'assets/conteudo/leituras_propias.pl.json',
  ]);
  final plRules = rulesFromJson(
    File('assets/conteudo/calendarios/PL.json').readAsStringSync(),
  );
  final pl = PlLabels(names);

  test('refPl_converts_books_like_the_Polish_lectionary', () {
    expect(refPl('Jo 3,16-18'), 'J 3,16-18');
    expect(refPl('At 2,1-11'), 'Dz 2,1-11');
    expect(refPl('Rm 8,31b-39'), 'Rz 8,31b-39');
    expect(refPl('Lc 1,26-38'), 'Łk 1,26-38');
    expect(refPl('Mc 16,15-20'), 'Mk 16,15-20');
    expect(refPl('Mt 1,1-17'), 'Mt 1,1-17');
    expect(refPl('Gn 49,2.8-10'), 'Rdz 49,2.8-10');
    expect(refPl('Jn 3,1-10'), 'Jon 3,1-10'); // Jonas
    expect(refPl('Jl 2,12-18'), 'Jl 2,12-18');
    expect(refPl('Gl 4,4-7'), 'Ga 4,4-7');
    expect(refPl('Fl 3,8-14'), 'Flp 3,8-14');
    expect(refPl('Cl 1,12-16'), 'Kol 1,12-16');
    expect(refPl('Ap 11,19a; 12,1-6a.10ab'), 'Ap 11,19a; 12,1-6a.10ab');
    expect(refPl('1Cor 7,25-35'), '1 Kor 7,25-35');
    expect(refPl('1 Jo 4,7-16'), '1 J 4,7-16');
    expect(refPl('1Sm 3,3-10.19'), '1 Sm 3,3-10.19');
    expect(refPl('1Pd 2,4-9'), '1 P 2,4-9');
    expect(refPl('Hb 4,14-16'), 'Hbr 4,14-16');
    expect(refPl('Tg 1,17-18'), 'Jk 1,17-18');
    expect(refPl('Sb 3,1-9'), 'Mdr 3,1-9');
    expect(refPl('Eclo 3,2-6.12-14'), 'Syr 3,2-6.12-14');
    expect(refPl('Ecl 1,2; 2,21-23'), 'Koh 1,2; 2,21-23');
    expect(refPl('Is 7,10-14'), 'Iz 7,10-14');
    expect(refPl('Jt 13,18bcde.19'), 'Jdt 13,18bcde.19');
    expect(refPl('Jó 19,1.23-27a'), 'Hi 19,1.23-27a');
    expect(refPl('Pr 8,22-35'), 'Prz 8,22-35');
    expect(refPl('Ab 1-4'), 'Ab 1-4');
    expect(refPl('Hab 1,2-3; 2,2-4'), 'Ha 1,2-3; 2,2-4');
    expect(
      refPl('Mt 1,16.18-21.24a ou Lc 2,41-51'),
      'Mt 1,16.18-21.24a albo Łk 2,41-51',
    );
    expect(refPl('Ap 12,10-12a e 13,1'), 'Ap 12,10-12a i 13,1');
  });

  test('refPl_psalms_use_the_hebrew_number_of_the_Polish_lectionary', () {
    // KEP (episkopat.pl/liturgia) e wiara.pl, 17/12/2026: "Ps 72" (CNBB: 71).
    expect(
      refPl('Sl 71(72),1-2.3-4.7-8.17 (R. 7)'),
      'Ps 72,1-2.3-4.7-8.17 (R. 7)',
    );
    expect(
      refPl('Sl 22(23),1-3a.3b-4.5.6 (R. 1)'),
      'Ps 23,1-3a.3b-4.5.6 (R. 1)',
    );
    expect(refPl('Sl 113A(114),1-2.3-4'), 'Ps 114,1-2.3-4');
    expect(
      refPl('Sl 88(89),2-3.21-22.25.27 (R. 2a)'),
      'Ps 89,2-3.21-22.25.27 (R. 2a)',
    );
    expect(refPl('Sl 149,1-2.3-4'), 'Ps 149,1-2.3-4'); // iguais nas duas
    expect(refPl('Sl 116(117),1.2 (R. Mc 16,15)'), 'Ps 117,1.2 (R. Mk 16,15)');
    expect(
      refPl('Sl 24(25),4-5ab.8-9.10 e 14 (R. Lc 21,28)'),
      'Ps 25,4-5ab.8-9.10 i 14 (R. Łk 21,28)',
    );
  });

  test('every_reference_converts_without_unknown_book', () {
    final bad = <String>[];
    var n = 0;
    for (final e in table.entries) {
      for (final r in e.value) {
        for (final ref in [r.ref, ?r.shortRef]) {
          final out = refPl(ref);
          n++;
          final book = RegExp(
            r'^(\d )?[A-ZŁ][a-ząćęłńóśźż]*',
          ).firstMatch(out.replaceFirst(RegExp(r'^albo\s+'), ''))?.group(0);
          if (!polishBookAbbreviations.contains(book) ||
              RegExp(r'\d[(\[]\d|\bSl\b|\bou\b').hasMatch(out)) {
            bad.add('${e.key}: $ref -> $out');
          }
        }
      }
    }
    expect(n, greaterThan(1000));
    expect(bad, isEmpty);
  });

  test('Florian usa as próprias leituras (sem clave quebrada)', () {
    final l = dayOf(d(2027, 5, 4), santoral, rules: plRules, labels: pl);
    expect(l.main.id, 'florian_martyr');
    expect(l.readingsKey, 'PL.florian_martyr');
    expect(readingsFor(l, table), isNotEmpty);
  });

  test('domingo antes da Epifania é II Niedziela po Narodzeniu Pańskim', () {
    final l = dayOf(d(2027, 1, 3), santoral, rules: plRules, labels: pl);
    expect(l.main.name, 'II Niedziela po Narodzeniu Pańskim');
  });

  test('our_lady_of_aparecida em polonês nomeia Aparecida', () {
    expect(
      names['our_lady_of_aparecida'],
      'Najświętsza Maryja Panna z Aparecidy',
    );
  });

  test('pl_labels_basic_names', () {
    const l = PlLabels();
    expect(
      dayOf(d(2026, 12, 25), santoral, labels: l).main.name,
      'Narodzenie Pańskie',
    );
    expect(
      dayOf(d(2027, 1, 6), santoral, rules: romanRules, labels: l).main.name,
      'Objawienie Pańskie',
    );
    expect(
      dayOf(d(2027, 1, 11), santoral, labels: l).main.name,
      'Poniedziałek 1 tygodnia zwykłego',
    );
    expect(
      dayOf(d(2026, 11, 15), santoral, labels: l).main.name,
      'XXXIII Niedziela zwykła',
    );
    expect(
      dayOf(d(2026, 11, 29), santoral, labels: l).main.name,
      'I Niedziela Adwentu',
    );
    expect(
      dayOf(d(2026, 12, 18), santoral, labels: l).main.name,
      'Piątek 18 grudnia',
    );
    expect(
      dayOf(d(2027, 2, 14), santoral, labels: l).main.name,
      'I Niedziela Wielkiego Postu',
    );
    expect(
      dayOf(d(2027, 3, 22), santoral, labels: l).main.name,
      'Wielki Poniedziałek',
    );
    expect(
      dayOf(d(2027, 2, 10), santoral, labels: l).main.name,
      'Środa Popielcowa',
    );
    expect(
      dayOf(d(2027, 2, 11), santoral, labels: l).main.name,
      'Czwartek po Popielcu',
    );
    expect(
      dayOf(d(2027, 3, 29), santoral, labels: l).main.name,
      'Poniedziałek Wielkanocny',
    );
    expect(
      dayOf(d(2027, 3, 30), santoral, labels: l).main.name,
      'Wtorek w oktawie Wielkanocy',
    );
    expect(
      dayOf(d(2027, 5, 6), santoral, rules: plRules, labels: l).main.name,
      isNot(contains('Wniebowstąpienie')),
    );
    expect(
      dayOf(d(2027, 5, 9), santoral, rules: plRules, labels: l).main.name,
      'Wniebowstąpienie Pańskie',
    );
    expect(
      dayOf(d(2027, 5, 27), santoral, rules: plRules, labels: l).main.name,
      'Najświętszego Ciała i Krwi Chrystusa',
    );
  });

  test('santoral_names_cover_all_ids', () {
    for (final e in santoral.entries) {
      expect(names[e.id]?.trim(), isNotEmpty, reason: e.id);
    }
  });

  test(
    'pl_labels_name_every_day_2024_2032_in_PL_and_ROMANO',
    () {
      var checked = 0;
      for (final rules in [romanRules, plRules]) {
        for (
          var x = d(2024, 1, 1);
          x.year <= 2032;
          x = d(x.year, x.month, x.day + 1)
        ) {
          final a = dayOf(x, santoral, rules: rules, labels: pl);
          expect(a.main.name.trim(), isNotEmpty, reason: '${rules.code} $x');
          // Nenhum nome em português, inglês, italiano nem francês.
          expect(
            a.main.name,
            isNot(
              matches(
                RegExp(r'São |Nossa |Saint |Notre |San |Sant|Domenica|Saint'),
              ),
            ),
            reason: '${rules.code} $x: ${a.main.name}',
          );
          for (final o in a.optional) {
            expect(o.name.trim(), isNotEmpty, reason: '${rules.code} $x');
          }
          checked++;
        }
      }
      expect(checked, greaterThan(2 * 3200));
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );

  test('every_proper_id_of_PL_has_a_polish_name', () {
    final proper =
        _json('assets/conteudo/calendarios/PL.json')['propio'] as List;
    expect(proper.length, greaterThanOrEqualTo(36));
    for (final e in proper) {
      final id = e['id'] as String;
      final n = pl.saint(id, e['nombre'] as String);
      expect(n.trim(), isNotEmpty, reason: id);
      expect(
        n,
        matches(RegExp(r'^(Św\.|Święci|Święta|Bł\.|Najświętsza|Błogosławion)')),
        reason: '$id: $n',
      );
    }
  });

  test('no_aparecida_on_12_10_in_PL', () {
    for (final y in [2026, 2027, 2028, 2029, 2030]) {
      final l = dayOf(d(y, 10, 12), santoral, rules: plRules, labels: pl);
      final ids = [l.main.id, ...l.optional.map((c) => c.id)];
      expect(ids.where((i) => i.contains('aparecida')), isEmpty, reason: '$y');
      expect(
        [
          l.main.name,
          ...l.optional.map((c) => c.name),
        ].where((n) => n.contains('Aparecida')),
        isEmpty,
        reason: '$y',
      );
    }
  });

  test('national_feasts_have_own_readings_and_dates_from_the_research', () {
    for (final e in plRules.proper) {
      if (e.grade != 'solenidade' && e.grade != 'festa') continue;
      final kinds = table[e.readingKey]?.map((l) => l.kind).toSet();
      expect(
        kinds,
        containsAll([ReadingKind.first, ReadingKind.psalm, ReadingKind.gospel]),
        reason: '${e.id} ${e.readingKey}',
      );
    }
  });

  test('own_psalms_of_PL_have_the_hebrew_number_after_the_greek_one', () {
    // CNBB escreve o número litúrgico (grego) e, entre parênteses, o hebraico
    // (+1 nos salmos 10 a 146): "Sl 123(124)" vira "Ps 124" em polonês.
    final own = _readingsOf(['assets/conteudo/leituras_propias.pl.json']);
    var psalms = 0;
    for (final e in own.entries) {
      for (final r in e.value.where((r) => r.kind == ReadingKind.psalm)) {
        final m = RegExp(r'^Sl (\d+)[AB]?\((\d+)\)').firstMatch(r.ref);
        if (m == null) continue; // Jt 13 (cântico) ou salmo sem diferença
        psalms++;
        expect(
          int.parse(m[2]!),
          int.parse(m[1]!) + 1,
          reason: '${e.key} ${r.ref}',
        );
      }
    }
    expect(psalms, greaterThan(20));
    expect(
      refPl('Sl 123(124),2-3.4-5.7b-8 (R. 7a)'),
      'Ps 124,2-3.4-5.7b-8 (R. 7a)',
    );
  });

  test('national_feast_is_never_without_readings_2026_2030', () {
    // Rainha da Polônia (3/5) em domingo da Páscoa e Filip i Jakub em 6/5, e
    // as solenidades que caem na oitava da Páscoa (Wojciech em 2030).
    final falhas = <String>[];
    var festas = 0;
    for (
      var x = d(2026, 1, 1);
      !x.isAfter(d(2030, 12, 31));
      x = d(x.year, x.month, x.day + 1)
    ) {
      final l = dayOf(x, santoral, rules: plRules, labels: pl);
      final t = readingsFor(l, table);
      if (t == null || t.isEmpty) falhas.add('$x ${l.readingsKey}');
      if (l.main.id.startsWith('adalbert') ||
          l.main.id.contains('queen_of_poland') ||
          l.main.id.startsWith('philip_and_james')) {
        festas++;
        final kinds = t?.map((r) => r.kind).toSet();
        expect(
          kinds,
          containsAll([
            ReadingKind.first,
            ReadingKind.psalm,
            ReadingKind.gospel,
          ]),
          reason: '$x ${l.main.id}',
        );
      }
    }
    expect(festas, greaterThanOrEqualTo(15));
    expect(falhas, isEmpty);
  });

  test('polish_readings_url_and_refs', () {
    for (final c in ['PL', 'ROMANO', 'US', null]) {
      expect(
        readingsUrlFor(AppLanguage.pl, c),
        'https://episkopat.pl/liturgia/',
      );
    }
    expect(readingRefFor(AppLanguage.pl, 'Jo 3,16-18'), 'J 3,16-18');
    expect(readingRefFor(AppLanguage.it, 'Jo 3,16-18'), 'Gv 3,16-18');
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
    await c.read(santoralNamesPlProvider.future);
    return c;
  }

  test('app in Polish with the Poland calendar and readings', () async {
    final c = await container('pl', 'PL');
    final day = c.read(liturgicalDayProvider('2027-04-23'))!;
    expect(day.main.id, 'adalbert_of_prague_bishop');
    expect(day.main.rank, Rank.solemnity);
    expect(day.main.name, startsWith('Św. Wojciech'));
    final table = await c.read(readingsTableProvider.future);
    expect(readingsKeyFor(day, table), 'PL.adalbert_of_prague_bishop');
    // Dia comum: nome do Tempo em polonês.
    expect(
      c.read(liturgicalDayProvider('2027-01-11'))!.main.name,
      'Poniedziałek 1 tygodnia zwykłego',
    );
    // Calendário romano com o app em polonês: nomes do santoral em polonês.
    final roman = await container('pl', 'ROMANO');
    expect(
      roman.read(liturgicalDayProvider('2027-12-08'))!.main.name,
      names['immaculate_conception_of_the_blessed_virgin_mary'],
    );
  });
}
