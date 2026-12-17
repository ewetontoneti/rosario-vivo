import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/labels_fr.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';
import 'package:rosario_vivo/features/liturgy/refs_fr.dart';

import '../../helpers/app_harness.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

Map<String, List<Reading>> _readingsOf(List<String> files) {
  final all = <String, List<Reading>>{};
  for (final f in files) {
    all.addAll(parseReadings(File(f).readAsStringSync()));
  }
  return all;
}

Map<String, String> _namesOf(String path) =>
    (jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>)
        .cast<String, String>();

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final names = _namesOf('assets/conteudo/fr/santoral_names.json');
  final table = _readingsOf([
    'assets/conteudo/leituras.json',
    'assets/conteudo/leituras_propias.json',
    'assets/conteudo/leituras_propias.en.json',
    'assets/conteudo/leituras_propias.fr.json',
  ]);

  test('refFr_converts_books_and_separators_like_the_AELF', () {
    expect(refFr('Jo 3,16-18'), 'Jn 3, 16-18');
    expect(refFr('At 2,1-11'), 'Ac 2, 1-11');
    expect(refFr('Jn 3,1-10'), 'Jon 3, 1-10');
    expect(refFr('1Cor 12,12-14'), '1 Co 12, 12-14');
    expect(refFr('1 Jo 4,7-16'), '1 Jn 4, 7-16');
    expect(refFr('Hb 4,14-16'), 'He 4, 14-16');
    expect(refFr('Tg 1,17-18'), 'Jc 1, 17-18');
    expect(refFr('1Pd 2,4-9'), '1 P 2, 4-9');
    expect(refFr('Nm 6,22-27'), 'Nb 6, 22-27');
    expect(refFr('Hab 1,2-3; 2,2-4'), 'Ha 1, 2-3; 2, 2-4');
    // Dois exemplos conferidos nas páginas da AELF.
    expect(refFr('At 3,13-15.17-19'), 'Ac 3, 13-15.17-19');
    expect(refFr('2Cor 4,13-5,1'), '2 Co 4, 13 – 5, 1');
    expect(refFr('Mt 1,16.18-21.24a ou Lc 2,41-51'), contains(' ou Lc 2, 41'));
  });

  test('refFr_psalms_keep_vulgate_number_with_hebrew_in_parentheses', () {
    // AELF, 17/12/2026: "Ps 71 (72), 1-2, 3-4, 7-8, 17".
    expect(
      refFr('Sl 71(72),1-2.3-4.7-8.17 (R. 7)'),
      'Ps 71 (72), 1-2, 3-4, 7-8, 17 (R. 7)',
    );
    // AELF, 14/2/2027: "Ps 24 (25), 4-5ab, 6-7bc, 8-9".
    expect(refFr('Sl 24(25),4-5ab.6-7bc.8-9'), 'Ps 24 (25), 4-5ab, 6-7bc, 8-9');
    expect(refFr('Sl 113A(114),1-2.3-4'), 'Ps 113A (114), 1-2, 3-4');
    expect(refFr('Sl 149,1-2.3-4'), 'Ps 149, 1-2, 3-4');
    expect(
      refFr('Sl 24(25),4-5ab.8-9.10 e 14 (R. Lc 21,28)'),
      'Ps 24 (25), 4-5ab, 8-9, 10 et 14 (R. Lc 21, 28)',
    );
  });

  test('every_reference_converts_without_unknown_book', () {
    final bad = <String>[];
    for (final e in table.entries) {
      for (final r in e.value) {
        for (final ref in [r.ref, ?r.shortRef]) {
          final fr = refFr(ref);
          final book = RegExp(
            r'^(\d )?[A-Za-z]+',
          ).firstMatch(fr.replaceFirst(RegExp(r'^ou\s+'), ''))?.group(0);
          if (!frenchBookAbbreviations.contains(book) ||
              RegExp(r'\d[(\[]\d|\d,\d|\bSl\b|\d e \d').hasMatch(fr)) {
            bad.add('${e.key}: $ref -> $fr');
          }
        }
      }
    }
    expect(bad, isEmpty);
  });

  test('fr_labels_basic_names', () {
    const l = FrLabels();
    final t = dayOf(d(2026, 12, 25), santoral, labels: l);
    expect(t.main.name, 'Nativité du Seigneur');
    expect(
      dayOf(d(2027, 1, 3), santoral, labels: l).main.name,
      'Épiphanie du Seigneur',
    );
    expect(
      dayOf(d(2027, 1, 11), santoral, labels: l).main.name,
      'Lundi de la 1re semaine du temps ordinaire',
    );
    expect(
      dayOf(d(2026, 11, 29), santoral, labels: l).main.name,
      '1er dimanche de l’Avent',
    );
    expect(
      dayOf(d(2026, 12, 18), santoral, labels: l).main.name,
      'Vendredi 18 décembre',
    );
    expect(
      dayOf(d(2027, 2, 14), santoral, labels: l).main.name,
      '1er dimanche de Carême',
    );
  });

  test('santoral_names_cover_all_ids', () {
    for (final e in santoral.entries) {
      expect(names[e.id]?.trim(), isNotEmpty, reason: e.id);
    }
    expect(names['mary_mother_of_the_church'], isNotNull);
    expect(names['immaculate_heart_of_mary'], isNotNull);
  });

  test('fr_labels_name_every_day_2024_2032', () {
    final fr = FrLabels(names);
    var checked = 0;
    for (
      var x = d(2024, 1, 1);
      x.year <= 2032;
      x = d(x.year, x.month, x.day + 1)
    ) {
      final a = dayOf(x, santoral, rules: romanRules, labels: fr);
      expect(a.main.name.trim(), isNotEmpty, reason: '$x');
      // Nenhum nome em português: os do santoral vêm todos do francês.
      expect(a.main.name, isNot(matches(RegExp(r'São |Santa |Nossa '))));
      for (final o in a.optional) {
        expect(o.name.trim(), isNotEmpty, reason: '$x');
      }
      checked++;
    }
    expect(checked, greaterThan(2900));
  });

  test('every_proper_id_of_the_18_countries_has_a_french_name', () {
    final caNames = _namesOf('assets/conteudo/calendarios/CA.fr.names.json');
    var checked = 0;
    for (final code in kFrenchCountries) {
      final j =
          jsonDecode(
                File(
                  'assets/conteudo/calendarios/$code.json',
                ).readAsStringSync(),
              )
              as Map<String, dynamic>;
      for (final e in (j['propio'] as List)) {
        final id = e['id'] as String;
        checked++;
        if (code == 'CA') {
          // O CA.json tem os nomes em inglês: o francês vem do arquivo de nomes.
          expect(caNames[id]?.trim(), isNotEmpty, reason: 'CA.$id');
          expect(caNames[id], isNot(e['nombre']), reason: 'CA.$id');
        } else {
          final n = names[id] ?? e['nombre'] as String;
          expect(n.trim(), isNotEmpty, reason: '$code.$id');
          expect(n, isNot(matches(RegExp(r'São |Santo |Nuestra |Nossa '))));
        }
      }
    }
    expect(checked, greaterThan(100));
    // O arquivo de nomes do Canadá não traz id que o CA.json não tem.
    final ca =
        jsonDecode(
              File('assets/conteudo/calendarios/CA.json').readAsStringSync(),
            )
            as Map<String, dynamic>;
    expect(caNames.keys.toSet(), {
      for (final e in ca['propio'] as List) e['id'] as String,
    });
    expect(File('assets/conteudo/calendarios/CA.fr.json').existsSync(), false);
  });

  test('no_aparecida_on_12_10_in_the_18_french_countries', () {
    for (final code in kFrenchCountries) {
      final r = rulesFromJson(
        File('assets/conteudo/calendarios/$code.json').readAsStringSync(),
      );
      for (final y in [2026, 2027, 2028, 2030]) {
        final l = dayOf(d(y, 10, 12), santoral, rules: r);
        final ids = [l.main.id, ...l.optional.map((c) => c.id)];
        expect(
          ids.where((i) => i.contains('aparecida')),
          isEmpty,
          reason: '$code $y',
        );
      }
    }
  });

  test('french_readings_url_and_refs', () {
    for (final c in ['FR', 'CA', 'CH', 'BE', 'ROMANO', null]) {
      expect(readingsUrlFor(AppLanguage.fr, c), 'https://www.aelf.org/');
    }
    expect(readingRefFor(AppLanguage.fr, 'Jo 3,16-18'), 'Jn 3, 16-18');
    expect(readingRefFor(AppLanguage.en, 'Jo 3,16-18'), 'Jn 3:16-18');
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
    await c.read(santoralNamesFrProvider.future);
    await c.read(caNamesFrProvider.future);
    await c.read(santoralNamesEnProvider.future);
    return c;
  }

  test(
    'fr_CA shows French names and en_CA English names on the same day',
    () async {
      final fr = await container('fr', 'CA');
      final en = await container('en', 'CA');
      expect(
        fr.read(liturgicalDayProvider('2026-01-07'))!.main.name,
        'Saint André Bessette, religieux',
      );
      expect(
        en.read(liturgicalDayProvider('2026-01-07'))!.main.name,
        'Saint André Bessette, Religious',
      );
      expect(
        fr.read(liturgicalDayProvider('2026-10-16'))!.main.name,
        startsWith('Sainte Marie-Marguerite d’Youville'),
      );
      expect(
        en.read(liturgicalDayProvider('2026-10-16'))!.main.name,
        startsWith('Saint Marguerite d’Youville'),
      );
      expect(
        fr.read(liturgicalDayProvider('2026-12-25'))!.main.name,
        'Nativité du Seigneur',
      );
      expect(
        en.read(liturgicalDayProvider('2026-12-25'))!.main.name,
        'The Nativity of the Lord',
      );
      // Mesmo calendário: as regras são as mesmas nos dois idiomas.
      expect(fr.read(calendarRulesProvider)!.code, 'CA');
      expect(en.read(calendarRulesProvider)!.code, 'CA');
    },
  );

  test('app in French with the France calendar and readings', () async {
    final c = await container('fr', 'FR');
    final day = c.read(liturgicalDayProvider('2026-05-30'))!;
    expect(day.main.name, 'Sainte Jeanne d’Arc, vierge');
    final table = await c.read(readingsTableProvider.future);
    expect(readingsFor(day, table), isNotNull);
    expect(table.keys.where((k) => k.startsWith('CD.')), isNotEmpty);
  });
}
