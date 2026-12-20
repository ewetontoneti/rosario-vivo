import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/labels_nl.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';
import 'package:rosario_vivo/features/liturgy/refs_nl.dart';
import 'package:rosario_vivo/features/offering/special_days.dart';
import 'package:rosario_vivo/features/prayers/prayers_content.dart';
import 'package:rosario_vivo/l10n/app_localizations_fr.dart';
import 'package:rosario_vivo/l10n/app_localizations_nl.dart';

import '../../helpers/app_harness.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

const _readingFiles = [
  'assets/conteudo/leituras.json',
  'assets/conteudo/leituras_propias.json',
  'assets/conteudo/leituras_propias.en.json',
  'assets/conteudo/leituras_propias.nl.json',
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

/// Marcas de nomes em outra língua (francês, português, inglês, italiano,
/// polonês, alemão). "Heilige" é holandês e não entra.
final _foreign = RegExp(
  r'\b(Saint|Sainte|Notre|Dame|São|Nossa|Beato|Our Lady|Blessed|Domenica|San|Santo|Nuestra Señora|Madonna|Hl\.|Sonntag|Bienheureux|Vierge)\b|Św\.|\bSt\.',
  unicode: true,
);

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final names = _json(
    'assets/conteudo/nl/santoral_names.json',
  ).cast<String, String>();
  final beNames =
      (_json('assets/conteudo/calendarios/BE.nl.names.json')['nomes'] as Map)
          .cast<String, String>();
  final table = _readingsOf(_readingFiles);
  final nl = _rules('NL');
  final sr = _rules('SR');
  final be = _rules('BE');
  final labels = NlLabels(names);
  final beLabels = NlLabels({...names, ...beNames});

  test('refNl_converts_books_like_the_Dutch_lectionary', () {
    expect(refNl('Jo 3,16-18'), 'Joh 3,16-18');
    expect(refNl('At 2,1-11'), 'Hand 2,1-11');
    expect(refNl('Rm 8,31b-39'), 'Rom 8,31b-39');
    expect(refNl('Lc 1,26-38'), 'Lc 1,26-38');
    expect(refNl('Mc 16,15-20'), 'Mc 16,15-20');
    expect(refNl('Gn 49,2.8-10'), 'Gen 49,2.8-10');
    expect(refNl('Dt 6,4-9'), 'Deut 6,4-9');
    expect(refNl('Ap 11,19a; 12,1-6a.10ab'), 'Apk 11,19a; 12,1-6a.10ab');
    expect(refNl('1Cor 7,25-35'), '1 Kor 7,25-35');
    expect(refNl('1 Jo 4,7-16'), '1 Joh 4,7-16');
    expect(refNl('1Sm 3,3-10.19'), '1 Sam 3,3-10.19');
    expect(refNl('Hb 4,14-16'), 'Heb 4,14-16');
    expect(refNl('Eclo 3,2-6.12-14'), 'Sir 3,2-6.12-14');
    expect(refNl('Ecl 1,2; 2,21-23'), 'Pred 1,2; 2,21-23');
    expect(refNl('Is 7,10-14'), 'Jes 7,10-14');
    expect(refNl('Jn 3,1-10'), 'Jona 3,1-10');
    expect(refNl('Jz 13,2-7'), 'Re 13,2-7');
    expect(
      refNl('Mt 1,16.18-21.24a ou Lc 2,41-51'),
      'Mt 1,16.18-21.24a of Lc 2,41-51',
    );
    expect(refNl('Ap 12,10-12a e 13,1'), 'Apk 12,10-12a en 13,1');
  });

  test('refNl_psalms_use_the_hebrew_number', () {
    expect(
      refNl('Sl 71(72),1-2.3-4.7-8.17 (R. 7)'),
      'Ps 72,1-2.3-4.7-8.17 (Refr. 7)',
    );
    expect(refNl('Sl 22(23),1-3a.3b-4.5.6'), 'Ps 23,1-3a.3b-4.5.6');
    expect(refNl('Sl 149,1-2.3-4'), 'Ps 149,1-2.3-4');
  });

  test('refNl_odd_spellings_of_the_data', () {
    // Variantes reais de `leituras.json`: refrão sem ponto ou com ":",
    // "cf" sem ponto ou com maiúscula, letras depois do número e um "l" no
    // lugar de 1.
    expect(
      refNl('Sl 67(68),10-11.20-21 (R 33a)'),
      'Ps 68,10-11.20-21 (Refr. 33a)',
    );
    expect(
      refNl('Sl 121(122),1-2.3-4a.4b-5.6-7.8-9 (R:.1)'),
      'Ps 122,1-2.3-4a.4b-5.6-7.8-9 (Refr. 1)',
    );
    expect(refNl('Sl 65(66),1-3a.4-5 (R . 1)'), 'Ps 66,1-3a.4-5 (Refr. 1)');
    expect(
      refNl('Sl 127(128),1-2.3.4-5 (R. cf 1a)'),
      'Ps 128,1-2.3.4-5 (Refr. vgl. 1a)',
    );
    expect(
      refNl('Sl 71(72),1-2.3-4ab.7-8 (R. Cf. 11)'),
      'Ps 72,1-2.3-4ab.7-8 (Refr. vgl. 11)',
    );
    expect(
      refNl('Dt 32,18-19.20.21 (R. cf.18a)'),
      'Deut 32,18-19.20.21 (Refr. vgl. 18a)',
    );
    expect(
      refNl('Sl 23(24),l-2.3-4ab.5-6 (R. cf. 6)'),
      'Ps 24,1-2.3-4ab.5-6 (Refr. vgl. 6)',
    );
    expect(
      refNl('Sl 113B(115),1-2.3-4.15-16 (R. 1)'),
      'Ps 115,1-2.3-4.15-16 (Refr. 1)',
    );
    expect(
      refNl('Sl 104(105),1-2 (R. cf. Sl 68[69],33)'),
      'Ps 105,1-2 (Refr. vgl. Ps 69,33)',
    );
    expect(refNl('Est 4,17k.l-m.r-t'), 'Est 4,17k.l-m.r-t');
  });

  test('every_reference_of_all_data_converts_without_unknown_book', () {
    final all = _readingsOf([
      ..._readingFiles,
      'assets/conteudo/leituras_propias.pt_PT.json',
      'assets/conteudo/leituras_propias.fr.json',
      'assets/conteudo/leituras_propias.it.json',
      'assets/conteudo/leituras_propias.pl.json',
      'assets/conteudo/leituras_propias.de.json',
    ]);
    final bad = <String>[];
    var n = 0;
    for (final e in all.entries) {
      for (final r in e.value) {
        for (final ref in [r.ref, ?r.shortRef]) {
          final out = refNl(ref);
          n++;
          final book = RegExp(
            r'^(\d )?[A-ZÀ-Ú][A-Za-zà-ÿ]*',
          ).firstMatch(out.replaceFirst(RegExp(r'^of\s+'), ''))?.group(0);
          if (!dutchBookAbbreviations.contains(book) ||
              RegExp(
                r'\d[(\[]\d|\bSl\b|\bou\b|\(R\b|\b[Cc]f\b|,l-',
              ).hasMatch(out)) {
            bad.add('${e.key}: $ref -> $out');
          }
        }
      }
    }
    expect(n, greaterThan(1000));
    expect(bad, isEmpty);
  });

  test('nl_labels_basic_names', () {
    const l = NlLabels();
    String name(DateTime x, [CalendarRules? r]) =>
        dayOf(x, santoral, rules: r ?? romanRules, labels: l).main.name;
    expect(name(d(2026, 12, 25)), 'Geboorte van de Heer (Kerstmis)');
    expect(name(d(2027, 1, 6)), 'Openbaring des Heren');
    expect(name(d(2027, 1, 11)), 'Maandag in week 1 door het jaar');
    expect(name(d(2026, 11, 15)), '33e zondag door het jaar');
    expect(name(d(2026, 11, 29)), '1e zondag van de Advent');
    expect(name(d(2026, 12, 2)), 'Woensdag in week 1 van de Advent');
    expect(name(d(2026, 12, 18)), 'Vrijdag 18 december');
    expect(name(d(2027, 2, 10)), 'Aswoensdag');
    expect(name(d(2027, 2, 11)), 'Donderdag na Aswoensdag');
    expect(name(d(2027, 2, 14)), '1e zondag van de Veertigdagentijd');
    expect(name(d(2027, 3, 22)), 'Heilige Maandag');
    expect(name(d(2027, 3, 29)), 'Paasmaandag');
    expect(name(d(2027, 3, 30)), 'Dinsdag onder het octaaf van Pasen');
    expect(name(d(2027, 5, 2)), '6e zondag van Pasen');
    expect(name(d(2027, 1, 3)), '2e zondag na Kerstmis');
    expect(name(d(2027, 5, 6), nl), 'Hemelvaart van de Heer');
    expect(name(d(2027, 5, 30), nl), startsWith('Sacramentsdag'));
    expect(
      name(d(2027, 5, 20), nl),
      'Onze Heer Jezus Christus, eeuwige Hogepriester',
    );
  });

  test('santoral_names_cover_all_ids', () {
    for (final e in santoral.entries) {
      expect(names[e.id]?.trim(), isNotEmpty, reason: e.id);
    }
  });

  test(
    'nl_labels_name_every_day_2024_2032_in_NL_SR_BE_and_ROMANO',
    () {
      var checked = 0;
      for (final (rules, l) in [
        (nl, labels),
        (sr, labels),
        (be, beLabels),
        (romanRules, labels),
      ]) {
        for (
          var x = d(2024, 1, 1);
          x.year <= 2032;
          x = d(x.year, x.month, x.day + 1)
        ) {
          final a = dayOf(x, santoral, rules: rules, labels: l);
          for (final c in [a.main, ...a.optional]) {
            expect(c.name.trim(), isNotEmpty, reason: '$x');
            expect(
              c.name,
              isNot(matches(_foreign)),
              reason: '${rules.code} $x ${c.id}: ${c.name}',
            );
            expect(c.name, isNot(contains('Aparecida')), reason: '$x');
          }
          checked++;
        }
      }
      expect(checked, greaterThan(4 * 3200));
    },
    timeout: const Timeout(Duration(minutes: 6)),
  );

  test('NL_rules: Driekoningen no domingo, Hemelvaart quinta, '
      'Sacramentsdag no domingo', () {
    String id(DateTime x) =>
        dayOf(x, santoral, rules: nl, labels: labels).main.id;
    expect(id(d(2027, 1, 3)), 'epiphany');
    expect(id(d(2028, 1, 2)), 'epiphany');
    expect(id(d(2027, 5, 6)), 'ascension_of_the_lord');
    expect(id(d(2027, 5, 30)), 'corpus_christi');
    expect(id(d(2027, 5, 27)), isNot('corpus_christi'));
    expect(id(d(2027, 5, 20)), 'our_lord_jesus_christ_the_eternal_high_priest');
    expect(id(d(2027, 6, 14)), 'lidwina_of_schiedam_virgin');
    expect(id(d(2027, 7, 9)), 'martyrs_of_gorkum');
    expect(id(d(2027, 7, 27)), 'titus_brandsma_priest_martyr');
    expect(id(d(2027, 11, 6)), 'holy_preachers_of_the_faith_in_our_regions');
    expect(id(d(2027, 11, 7)), 'willibrord_of_utrecht_bishop');
    expect(id(d(2028, 7, 11)), 'benedict_of_nursia_abbot');
    expect(
      dayOf(d(2027, 11, 7), santoral, rules: nl).main.rank,
      Rank.solemnity,
    );
  });

  test('SR_rules: Epifania e Ascensão no domingo, Corpus na quinta, '
      'Peerke Donders', () {
    String id(DateTime x) =>
        dayOf(x, santoral, rules: sr, labels: labels).main.id;
    expect(id(d(2027, 1, 3)), 'epiphany');
    expect(id(d(2027, 5, 9)), 'ascension_of_the_lord');
    expect(id(d(2027, 5, 6)), isNot('ascension_of_the_lord'));
    expect(id(d(2027, 5, 27)), 'corpus_christi');
    final jan14 = dayOf(d(2027, 1, 14), santoral, rules: sr, labels: labels);
    expect(
      [jan14.main, ...jan14.optional].map((c) => c.name),
      contains('Zalige Petrus (Peerke) Donders, priester'),
    );
  });

  test('every_proper_id_has_a_dutch_and_a_portuguese_name', () {
    for (final code in ['NL', 'SR']) {
      final proper =
          _json('assets/conteudo/calendarios/$code.json')['propio'] as List;
      final pt = _json('assets/conteudo/calendarios/nomes_pt.$code.json');
      for (final e in proper) {
        final id = e['id'] as String;
        final n = labels.saint(id, e['nombre'] as String);
        expect(n.trim(), isNotEmpty, reason: id);
        expect(n, isNot(matches(_foreign)), reason: '$id: $n');
        expect(pt['$code.$id'], isNotNull, reason: id);
      }
    }
    final beProper =
        _json('assets/conteudo/calendarios/BE.json')['propio'] as List;
    for (final e in beProper) {
      final id = e['id'] as String;
      expect(beNames[id], isNotNull, reason: 'BE.nl.names: $id');
      expect(beNames[id], isNot(matches(_foreign)), reason: id);
    }
    expect(beNames.keys.toSet(), {for (final e in beProper) e['id']});
  });

  test('no_aparecida_on_12_10', () {
    for (final rules in [nl, sr, be]) {
      for (final y in [2026, 2027, 2028, 2029, 2030]) {
        final l = dayOf(d(y, 10, 12), santoral, rules: rules, labels: labels);
        for (final c in [l.main, ...l.optional]) {
          expect(c.id, isNot(contains('aparecida')));
          expect(c.name, isNot(contains('Aparecida')));
        }
      }
    }
  });

  test('national_feasts_have_own_readings', () {
    var n = 0;
    for (final e in nl.proper) {
      if (e.grade != 'solenidade' && e.grade != 'festa') continue;
      final kinds = table[e.readingKey]?.map((l) => l.kind).toSet();
      expect(kinds, contains(ReadingKind.gospel), reason: e.id);
      expect(kinds, contains(ReadingKind.first), reason: e.id);
      n++;
    }
    expect(n, greaterThanOrEqualTo(10));
  });

  test('a_day_is_never_without_readings_2026_2030', () {
    final falhas = <String>[];
    for (final rules in [nl, sr]) {
      for (
        var x = d(2026, 1, 1);
        !x.isAfter(d(2030, 12, 31));
        x = d(x.year, x.month, x.day + 1)
      ) {
        final l = dayOf(x, santoral, rules: rules, labels: labels);
        final t = readingsFor(l, table);
        if (t == null || t.isEmpty) {
          falhas.add('${rules.code} ${x.toIso8601String().substring(0, 10)}');
        }
      }
    }
    expect(falhas, isEmpty);
  });

  test('dutch_readings_url_and_refs', () {
    for (final c in ['NL', 'SR', 'BE', 'ROMANO', null]) {
      expect(
        readingsUrlFor(AppLanguage.nl, c),
        'https://dagelijksevangelie.org/NL',
      );
    }
    expect(readingRefFor(AppLanguage.nl, 'Jo 3,16-18'), 'Joh 3,16-18');
  });

  test('idioma e calendário holandeses', () {
    (AppLanguage, String) choose(Locale device, {String? country}) {
      final l = resolveLanguage(device: device);
      return (
        l,
        resolveCalendarCountry(lang: l, device: device, manual: country),
      );
    }

    expect(choose(const Locale('nl', 'NL')), (AppLanguage.nl, 'NL'));
    expect(choose(const Locale('nl', 'SR')), (AppLanguage.nl, 'SR'));
    expect(choose(const Locale('nl', 'BE')), (AppLanguage.nl, 'BE'));
    // Holandês fora dos 3 países (Alemanha, Aruba, Curaçao): Romano.
    expect(choose(const Locale('nl', 'DE')), (AppLanguage.nl, 'ROMANO'));
    expect(choose(const Locale('nl', 'AW')), (AppLanguage.nl, 'ROMANO'));
    expect(choose(const Locale('nl')), (AppLanguage.nl, 'ROMANO'));
    // Outra língua nos Países Baixos ou no Suriname → holandês.
    expect(choose(const Locale('tr', 'NL')), (AppLanguage.nl, 'NL'));
    expect(choose(const Locale('fy', 'NL')), (AppLanguage.nl, 'NL'));
    expect(choose(const Locale('hi', 'SR')), (AppLanguage.nl, 'SR'));
    // As línguas que o app já tem ficam com elas.
    expect(choose(const Locale('en', 'NL')), (AppLanguage.en, 'ROMANO'));
    expect(choose(const Locale('de', 'NL')), (AppLanguage.de, 'ROMANO'));
    // Bélgica: francês segue francês com o calendário belga; outra língua na
    // Bélgica vai para o francês (lista do francês, que vem antes).
    expect(choose(const Locale('fr', 'BE')), (AppLanguage.fr, 'BE'));
    expect(choose(const Locale('tr', 'BE')), (AppLanguage.fr, 'BE'));
    expect(choose(const Locale('de', 'BE')).$1, AppLanguage.de);
    // Escolha manual.
    expect(choose(const Locale('nl', 'NL'), country: 'SR'), (
      AppLanguage.nl,
      'SR',
    ));
    expect(choose(const Locale('en', 'US'), country: 'NL'), (
      AppLanguage.en,
      'NL',
    ));
  });

  test('Moederdag e Onze Lieve Vrouw ter Nood', () {
    // Moederdag: 2º domingo de maio (2027-05-09, 2028-05-14).
    for (final c in ['NL', 'SR']) {
      expect(isMothersDay(c, DateTime(2027, 5, 9)), isTrue, reason: c);
      expect(isMothersDay(c, DateTime(2028, 5, 14)), isTrue, reason: c);
      expect(isMothersDay(c, DateTime(2027, 5, 2)), isFalse, reason: c);
    }
    final l = AppLocalizationsNl();
    expect(
      specialOfferMessage(DateTime(2027, 5, 9), l, country: 'NL'),
      l.offeringInviteMothersDay,
    );
    expect(
      specialOfferMessage(DateTime(2027, 8, 15), l, country: 'NL'),
      l.offeringInviteAparecida,
    );
    expect(l.offeringInviteAparecida, contains('ter Nood'));
    for (final c in ['BE', 'SR', 'ROMANO']) {
      expect(
        specialOfferMessage(DateTime(2027, 8, 15), l, country: c),
        isNot(l.offeringInviteAparecida),
        reason: c,
      );
    }
    expect(
      specialOfferMessage(DateTime(2027, 10, 12), l, country: 'NL'),
      isNot(l.offeringInviteAparecida),
    );
  });

  Future<ProviderContainer> container(
    String country, {
    String lang = 'nl',
  }) async {
    final c = ProviderContainer(
      overrides: await testOverrides(
        prefs: {'pref.language': lang, 'pref.calendarCountry': country},
      ),
    );
    addTearDown(c.dispose);
    await c.read(santoralProvider.future);
    await c.read(rulesByCodeProvider.future);
    if (lang == 'nl') {
      await c.read(santoralNamesNlProvider.future);
      await c.read(beNamesNlProvider.future);
    } else {
      await c.read(santoralNamesFrProvider.future);
      await c.read(santoralNamesEnProvider.future);
    }
    return c;
  }

  test('app em holandês carrega o NL e as leituras próprias', () async {
    final c = await container('NL');
    expect(c.read(calendarRulesProvider)!.code, 'NL');
    final day = c.read(liturgicalDayProvider('2027-11-07'))!;
    expect(day.main.id, 'willibrord_of_utrecht_bishop');
    expect(day.main.rank, Rank.solemnity);
    expect(
      day.main.name,
      'Heilige Willibrord, bisschop, patroon van Nederland',
    );
    final readings = await c.read(readingsTableProvider.future);
    final r = readingsFor(day, readings)!;
    expect(r.map((x) => x.kind), contains(ReadingKind.gospel));
    expect(
      c.read(liturgicalDayProvider('2027-01-11'))!.main.name,
      'Maandag in week 1 door het jaar',
    );
  });

  test(
    'holandês na Bélgica: nomes flamengos; francês continua francês',
    () async {
      final c = await container('BE');
      expect(c.read(calendarRulesProvider)!.code, 'BE');
      expect(
        c.read(liturgicalDayProvider('2027-05-10'))!.main.name,
        'Heilige Damiaan de Veuster, priester',
      );
      expect(
        c.read(liturgicalDayProvider('2027-11-03'))!.main.name,
        'Heilige Hubertus van Luik, bisschop',
      );
      final fr = await container('BE', lang: 'fr');
      expect(
        fr.read(liturgicalDayProvider('2027-05-10'))!.main.name,
        'Saint Damien de Veuster, prêtre',
      );
      expect(AppLocalizationsFr().localeName, 'fr');
    },
  );

  test('nl_saint_card_matches_proper_celebration_of_the_country', () async {
    final saints = parseSaints(
      File('assets/conteudo/nl/santos.json').readAsStringSync(),
    );
    String head(String n) => n.split(',').first.trim();
    for (final (code, propio) in [
      ('NL', {for (final e in nl.proper) e.id}),
      ('BE', {for (final e in be.proper) e.id}),
    ]) {
      final c = await container(code);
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
      expect(checked, greaterThanOrEqualTo(code == 'NL' ? 10 : 3));
    }
  });
}
