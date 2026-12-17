import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/labels_it.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';
import 'package:rosario_vivo/features/liturgy/refs_it.dart';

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

Map<String, String> _namesOf(String path) => _json(path).cast<String, String>();

const _italianCalendars = ['IT', 'SM', 'VA', 'CH'];

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final names = _namesOf('assets/conteudo/it/santoral_names.json');
  final chIt = _json('assets/conteudo/calendarios/CH.it.names.json');
  final chItNames = (chIt['nomes'] as Map).cast<String, String>();
  final table = _readingsOf([
    'assets/conteudo/leituras.json',
    'assets/conteudo/leituras_propias.json',
    'assets/conteudo/leituras_propias.en.json',
    'assets/conteudo/leituras_propias.pt_PT.json',
    'assets/conteudo/leituras_propias.fr.json',
    'assets/conteudo/leituras_propias.it.json',
  ]);

  /// Regras do calendário como o app em italiano as monta (a Suíça soma o
  /// próprio de Lugano).
  CalendarRules italianRules(String code) => rulesFromJson(
    File('assets/conteudo/calendarios/$code.json').readAsStringSync(),
    extraProper: code == 'CH' ? chIt['propio'] as List : const [],
    variant: code == 'CH' ? 'it' : null,
  );

  /// Nomes em italiano do app para o calendário [code].
  ItLabels labelsFor(String code) =>
      ItLabels({...names, if (code == 'CH') ...chItNames});

  test('refIt_converts_books_like_the_CEI_lectionary', () {
    expect(refIt('Jo 3,16-18'), 'Gv 3,16-18');
    expect(refIt('At 2,1-11'), 'At 2,1-11');
    expect(refIt('Jn 3,1-10'), 'Gn 3,1-10'); // Giona
    expect(refIt('Gn 49,2.8-10'), 'Gen 49,2.8-10'); // CEI, 17/12/2026
    expect(refIt('1Sm 3,3-10.19'), '1Sam 3,3-10.19'); // CEI, 17/1/2027
    expect(refIt('1Cor 6,13-15.17-20'), '1Cor 6,13-15.17-20');
    expect(refIt('1 Jo 4,7-16'), '1Gv 4,7-16');
    expect(refIt('Gl 4,4-7'), 'Gal 4,4-7');
    expect(refIt('Jl 2,12-18'), 'Gl 2,12-18');
    expect(refIt('Hab 1,2-3; 2,2-4'), 'Ab 1,2-3; 2,2-4');
    expect(refIt('Ab 1-4'), 'Abd 1-4');
    expect(refIt('Hb 4,14-16'), 'Eb 4,14-16');
    expect(refIt('Tg 1,17-18'), 'Gc 1,17-18');
    expect(refIt('1Pd 2,4-9'), '1Pt 2,4-9');
    expect(refIt('Eclo 3,2-6.12-14'), 'Sir 3,2-6.12-14');
    expect(refIt('Ecl 1,2; 2,21-23'), 'Qo 1,2; 2,21-23');
    expect(refIt('Jr 1,4-10'), 'Ger 1,4-10');
    expect(refIt('Js 5,9-12'), 'Gs 5,9-12');
    expect(refIt('Jz 13,2-7'), 'Gdc 13,2-7');
    expect(refIt('2Cor 4,13-5,1'), '2Cor 4,13-5,1');
    expect(
      refIt('Mt 1,16.18-21.24a ou Lc 2,41-51'),
      'Mt 1,16.18-21.24a oppure Lc 2,41-51',
    );
  });

  test('refIt_psalms_keep_the_liturgical_number_with_hebrew_in_brackets', () {
    // CEI, 17/12/2026: "Dal Sal 71 (72)"; Vatican News e Silvestrini: "Sal 71".
    expect(
      refIt('Sl 71(72),1-2.3-4.7-8.17 (R. 7)'),
      'Sal 71 (72),1-2.3-4.7-8.17 (R. 7)',
    );
    expect(refIt('Sl 113A(114),1-2.3-4'), 'Sal 113A (114),1-2.3-4');
    expect(refIt('Sl 149,1-2.3-4'), 'Sal 149,1-2.3-4');
    expect(
      refIt('Sl 24(25),4-5ab.8-9.10 e 14 (R. Lc 21,28)'),
      'Sal 24 (25),4-5ab.8-9.10 e 14 (R. Lc 21,28)',
    );
  });

  test('every_reference_converts_without_unknown_book', () {
    final bad = <String>[];
    for (final e in table.entries) {
      for (final r in e.value) {
        for (final ref in [r.ref, ?r.shortRef]) {
          final it = refIt(ref);
          final book = RegExp(
            r'^\d?[A-Za-z]+',
          ).firstMatch(it.replaceFirst(RegExp(r'^oppure\s+'), ''))?.group(0);
          if (!italianBookAbbreviations.contains(book) ||
              RegExp(r'\d[(\[]\d|\bSl\b|\bou\b').hasMatch(it)) {
            bad.add('${e.key}: $ref -> $it');
          }
        }
      }
    }
    expect(bad, isEmpty);
  });

  test('it_labels_basic_names', () {
    const l = ItLabels();
    expect(
      dayOf(d(2026, 12, 25), santoral, labels: l).main.name,
      'Natale del Signore',
    );
    expect(
      dayOf(d(2027, 1, 6), santoral, rules: romanRules, labels: l).main.name,
      'Epifania del Signore',
    );
    // CEI, 11/1/2027: "Lunedì della I settimana del Tempo Ordinario".
    expect(
      dayOf(d(2027, 1, 11), santoral, labels: l).main.name,
      'Lunedì della I settimana del Tempo Ordinario',
    );
    // CEI, 15/11/2026: "XXXIII Domenica del Tempo Ordinario".
    expect(
      dayOf(d(2026, 11, 15), santoral, labels: l).main.name,
      'XXXIII Domenica del Tempo Ordinario',
    );
    expect(
      dayOf(d(2026, 11, 29), santoral, labels: l).main.name,
      'I Domenica di Avvento',
    );
    expect(
      dayOf(d(2026, 12, 18), santoral, labels: l).main.name,
      'Venerdì 18 dicembre',
    );
    expect(
      dayOf(d(2027, 2, 14), santoral, labels: l).main.name,
      'I Domenica di Quaresima',
    );
    expect(
      dayOf(d(2027, 3, 22), santoral, labels: l).main.name,
      'Lunedì santo',
    );
  });

  test('santoral_names_cover_all_ids', () {
    for (final e in santoral.entries) {
      expect(names[e.id]?.trim(), isNotEmpty, reason: e.id);
    }
    expect(names['mary_mother_of_the_church'], isNotNull);
    expect(names['immaculate_heart_of_mary'], isNotNull);
  });

  test(
    'it_labels_name_every_day_2024_2032_in_the_4_calendars',
    () {
      var checked = 0;
      for (final code in ['ROMANO', ..._italianCalendars]) {
        final rules = code == 'ROMANO' ? romanRules : italianRules(code);
        final it = labelsFor(code);
        for (
          var x = d(2024, 1, 1);
          x.year <= 2032;
          x = d(x.year, x.month, x.day + 1)
        ) {
          final a = dayOf(x, santoral, rules: rules, labels: it);
          expect(a.main.name.trim(), isNotEmpty, reason: '$code $x');
          // Nenhum nome em português nem em francês.
          expect(
            a.main.name,
            isNot(matches(RegExp(r'São |Nossa |Saint |Notre'))),
            reason: '$code $x',
          );
          for (final o in a.optional) {
            expect(o.name.trim(), isNotEmpty, reason: '$code $x');
          }
          checked++;
        }
      }
      expect(checked, greaterThan(5 * 3200));
    },
    timeout: const Timeout(Duration(minutes: 3)),
  );

  test('every_proper_id_of_IT_SM_VA_CH_has_an_italian_name', () {
    var checked = 0;
    for (final code in _italianCalendars) {
      final it = labelsFor(code);
      final proper = [
        ...(_json('assets/conteudo/calendarios/$code.json')['propio'] as List),
        if (code == 'CH') ...chIt['propio'] as List,
      ];
      for (final e in proper) {
        final id = e['id'] as String;
        final n = it.saint(id, e['nombre'] as String);
        expect(n.trim(), isNotEmpty, reason: '$code.$id');
        expect(
          n,
          matches(RegExp(r'^(San|Sant|Santa|Santi|Beata|Beato|Anniversario)')),
          reason: '$code.$id: $n',
        );
        checked++;
      }
    }
    expect(checked, greaterThan(35));
    // O arquivo da Suíça em italiano só traz próprio de dias que ele nomeia.
    for (final e in chIt['propio'] as List) {
      expect(chItNames[e['id']], e['nombre'], reason: e['id'] as String);
    }
    expect(File('assets/conteudo/calendarios/CH.it.json').existsSync(), false);
  });

  test('no_aparecida_on_12_10_in_the_4_italian_calendars', () {
    for (final code in _italianCalendars) {
      final r = italianRules(code);
      for (final y in [2026, 2027, 2028, 2030]) {
        final l = dayOf(
          d(y, 10, 12),
          santoral,
          rules: r,
          labels: labelsFor(code),
        );
        final ids = [l.main.id, ...l.optional.map((c) => c.id)];
        expect(
          ids.where((i) => i.contains('aparecida')),
          isEmpty,
          reason: '$code $y',
        );
      }
    }
  });

  test('feasts_of_the_4_calendars_have_own_readings', () {
    for (final code in _italianCalendars) {
      for (final e in italianRules(code).proper) {
        if (e.grade != 'solenidade' && e.grade != 'festa') continue;
        if (!e.readingKey!.contains('.')) continue; // GRC devolvido
        final kinds = table[e.readingKey]?.map((l) => l.kind).toSet();
        expect(
          kinds,
          containsAll([
            ReadingKind.first,
            ReadingKind.psalm,
            ReadingKind.gospel,
          ]),
          reason: '$code ${e.id} ${e.readingKey}',
        );
      }
    }
  });

  test('italian_readings_url_and_refs', () {
    for (final c in ['IT', 'SM', 'VA', 'CH', 'ROMANO', null]) {
      expect(
        readingsUrlFor(AppLanguage.it, c),
        'https://www.chiesacattolica.it/liturgia-del-giorno/',
      );
    }
    expect(readingRefFor(AppLanguage.it, 'Jo 3,16-18'), 'Gv 3,16-18');
    expect(readingRefFor(AppLanguage.fr, 'Jo 3,16-18'), 'Jn 3, 16-18');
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
    await c.read(santoralNamesItProvider.future);
    await c.read(chNamesItProvider.future);
    await c.read(santoralNamesFrProvider.future);
    return c;
  }

  test('it_CH shows Italian names and fr_CH French on the same day', () async {
    final it = await container('it', 'CH');
    final fr = await container('fr', 'CH');
    expect(
      it.read(liturgicalDayProvider('2026-09-25'))!.main.name,
      'San Nicolao della Flüe, eremita, patrono della Svizzera',
    );
    expect(
      fr.read(liturgicalDayProvider('2026-09-25'))!.main.name,
      'Saint Nicolas de Flüe, ermite',
    );
    expect(
      it.read(liturgicalDayProvider('2026-09-22'))!.main.name,
      'Santi Maurizio e compagni, martiri',
    );
    expect(
      it.read(liturgicalDayProvider('2026-12-25'))!.main.name,
      'Natale del Signore',
    );
    expect(it.read(calendarRulesProvider)!.code, 'CH');
    expect(fr.read(calendarRulesProvider)!.code, 'CH');
  });

  test('Swiss French does not get the Lugano proper', () async {
    final it = await container('it', 'CH');
    final fr = await container('fr', 'CH');
    // 1/9: Beata Vergine del Sasso (festa) só em italiano.
    expect(
      it.read(liturgicalDayProvider('2026-09-01'))!.main.id,
      'our_lady_of_sasso',
    );
    final frSasso = fr.read(liturgicalDayProvider('2026-09-01'))!;
    expect([
      frSasso.main.id,
      ...frSasso.optional.map((c) => c.id),
    ], isNot(contains('our_lady_of_sasso')));
    // 4/11: San Carlo Borromeo é festa em Lugano, memória no francês.
    final itCarlo = it.read(liturgicalDayProvider('2026-11-04'))!;
    expect(
      [itCarlo.main.id, itCarlo.main.rank],
      ['charles_borromeo_bishop', Rank.feast],
    );
    final frCarlo = fr.read(liturgicalDayProvider('2026-11-04'))!;
    expect(
      [frCarlo.main.id, frCarlo.main.rank],
      ['charles_borromeo_bishop', Rank.memorial],
    );
    expect(
      fr.read(calendarRulesProvider)!.proper.map((e) => e.id),
      isNot(contains('dedication_of_the_cathedral_lugano')),
    );
  });

  test('app in Italian with the Italy calendar and readings', () async {
    final c = await container('it', 'IT');
    final day = c.read(liturgicalDayProvider('2027-10-04'))!;
    expect(day.main.id, 'francis_of_assisi');
    expect(day.main.rank, Rank.feast);
    expect(day.main.name, startsWith('San Francesco d'));
    final table = await c.read(readingsTableProvider.future);
    expect(readingsKeyFor(day, table), 'IT.francis_of_assisi');
    final sm = await container('it', 'SM');
    expect(
      sm.read(liturgicalDayProvider('2026-09-03'))!.main.name,
      'San Marino, diacono',
    );
  });
}
