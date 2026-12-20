import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/labels_lt.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';
import 'package:rosario_vivo/features/liturgy/refs_lt.dart';
import 'package:rosario_vivo/features/prayers/prayers_content.dart';

import '../../helpers/app_harness.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

const _readingFiles = [
  'assets/conteudo/leituras.json',
  'assets/conteudo/leituras_propias.json',
  'assets/conteudo/leituras_propias.lt.json',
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

/// Marcas de nomes em outras línguas (português, inglês, alemão...).
final _foreign = RegExp(
  r'\b(Saint|Sainte|Notre|Dame|São|Nossa|Beato|Our Lady|Blessed|San|Santa|Santo|Hl\.|Heilige|Nuestra Señora|Madonna|Sveti|Svätý)\b|\bSv\.|Św\.|\bSt\.',
  unicode: true,
);

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final names = _json(
    'assets/conteudo/lt/santoral_names.json',
  ).cast<String, String>();
  final table = _readingsOf(_readingFiles);
  const lithuanian = ['LT'];
  final labels = LtLabels(names);

  test('refLt_converts_books_like_the_Lithuanian_lectionary', () {
    // Formas das páginas diárias do lk.katalikai.lt.
    expect(refLt('Jo 3,16-18'), 'Jn 3, 16–18');
    expect(refLt('At 13,46-49'), 'Apd 13, 46–49');
    expect(refLt('Rm 8,28-30'), 'Rom 8, 28–30');
    expect(refLt('Lc 10,1-12.17-20'), 'Lk 10, 1–12. 17–20');
    expect(refLt('Mc 16,15-20'), 'Mk 16, 15–20');
    expect(refLt('Gn 22,9-18'), 'Pr 22, 9–18');
    expect(refLt('Lv 19,1-2.17-19a'), 'Kun 19, 1–2. 17–19a');
    expect(refLt('Pr 2,1-9'), 'Pat 2, 1–9');
    expect(refLt('Is 9,1-3.5-6'), 'Iz 9, 1–3. 5–6');
    expect(refLt('Mq 5,1-4a'), 'Mch 5, 1–4a');
    expect(refLt('Os 2,16b.17b.21-22'), 'Oz 2, 16b. 17b. 21–22');
    expect(refLt('1Jo 1,5-2,2'), '1 Jn 1, 5 – 2, 2');
    expect(refLt('1 Jo 4,7-16'), '1 Jn 4, 7–16');
    expect(refLt('1Sm 2,4-8'), '1 Sam 2, 4–8');
    expect(refLt('1Rs 19,9a.11-13a'), '1 Kar 19, 9a. 11–13a');
    expect(refLt('Jn 3,1-10'), 'Jon 3, 1–10');
    expect(refLt('Hb 10,4-10'), 'Žyd 10, 4–10');
    expect(refLt('Gl 4,4-7'), 'Gal 4, 4–7');
    expect(refLt('Fl 3,8-14'), 'Fil 3, 8–14');
    expect(refLt('Cl 1,24-28'), 'Kol 1, 24–28');
    expect(refLt('Eclo 3,2-6'), 'Sir 3, 2–6');
    expect(refLt('Gn 22,9-18 ou Hb 10,4-10'), 'Pr 22, 9–18 arba Žyd 10, 4–10');
  });

  test('refLt_psalms_use_the_hebrew_number_of_the_Lithuanian_lectionary', () {
    // lk.katalikai.lt: "Ps 72, 1–2. 12–13. 18–19" e o refrão "P.".
    expect(
      refLt('Sl 71(72),1-2.12-13.18-19 (R. 7)'),
      'Ps 72, 1–2. 12–13. 18–19 (P. 7)',
    );
    expect(
      refLt('Sl 14(15),2-3a.3bc-4ab.5 (R. 1)'),
      'Ps 15, 2–3a. 3bc–4ab. 5 (P. 1)',
    );
    expect(refLt('Sl 113A(114),1-2.3-4'), 'Ps 114, 1–2. 3–4');
    expect(
      refLt('Sl 116(117),1.2 (R. Mc 16,15)'),
      'Ps 117, 1. 2 (P. Mk 16, 15)',
    );
  });

  test('refLt_handles_odd_spellings_of_the_data', () {
    expect(refLt('Sl 32(33),1-2 (R 33a)'), 'Ps 33, 1–2 (P. 33a)');
    expect(refLt('Sl 18(19),2-5 (R:.1)'), 'Ps 19, 2–5 (P. 1)');
    expect(refLt('Sl 18(19),2-5 (R . 1)'), 'Ps 19, 2–5 (P. 1)');
    expect(refLt('Sl 33(34),2-9 (R. cf.18a)'), 'Ps 34, 2–9 (P. plg. 18a)');
    expect(refLt('Sl 33(34),2-9 (R. cf 18a)'), 'Ps 34, 2–9 (P. plg. 18a)');
    expect(refLt('Sl 23(24),l-2'), 'Ps 24, 1–2');
    expect(refLt('Eclo 24,1-4 (gr. 1-2)'), 'Sir 24, 1–4 (gr. 1–2)');
    expect(refLt('Eclo 15,16-21 (gr.15-20)'), 'Sir 15, 16–21 (gr. 15–20)');
    expect(refLt('Sl 103(104),1ab e 24ac'), 'Ps 104, 1ab ir 24ac');
  });

  test('every_reference_of_all_data_converts_without_unknown_book', () {
    final bad = <String>[];
    var n = 0;
    final all = _readingsOf([
      ..._readingFiles,
      'assets/conteudo/leituras_propias.en.json',
      'assets/conteudo/leituras_propias.fr.json',
      'assets/conteudo/leituras_propias.pt_PT.json',
      'assets/conteudo/leituras_propias.it.json',
      'assets/conteudo/leituras_propias.pl.json',
      'assets/conteudo/leituras_propias.de.json',
    ]);
    for (final e in all.entries) {
      for (final r in e.value) {
        for (final ref in [r.ref, ?r.shortRef]) {
          final out = refLt(ref);
          n++;
          final book = RegExp(
            r'^(\d )?[A-ZĄČĘĖĮŠŲŪŽ][A-Za-ząčęėįšųūž]*',
          ).firstMatch(out.replaceFirst(RegExp(r'^arba\s+'), ''))?.group(0);
          if (!lithuanianBookAbbreviations.contains(book) ||
              RegExp(
                r'\d[(\[]\d|\bSl\b|\bou\b|\(R[\s.:]|\b[Cc]f\b|,l-|\d,\d|\(gr\.\d|\d-\d',
              ).hasMatch(out)) {
            bad.add('${e.key}: $ref -> $out');
          }
        }
      }
    }
    expect(n, greaterThan(1000));
    expect(bad, isEmpty);
  });

  test('lt_labels_basic_names', () {
    String name(DateTime x, [CalendarRules? r]) =>
        dayOf(x, santoral, rules: r ?? romanRules, labels: labels).main.name;
    // Formas das páginas diárias do lk.katalikai.lt (2026 e 2027).
    expect(
      name(d(2026, 12, 25)),
      'Mūsų Viešpaties Jėzaus Kristaus Gimimas (Kalėdos)',
    );
    expect(name(d(2027, 1, 1)), 'Švč. Mergelė Marija, Dievo Gimdytoja');
    expect(name(d(2027, 1, 6)), 'Kristaus Apsireiškimas (Trys Karaliai)');
    expect(name(d(2026, 1, 12)), 'I eilinės savaitės pirmadienis');
    expect(name(d(2026, 11, 26)), 'XXXIV eilinės savaitės ketvirtadienis');
    expect(name(d(2027, 10, 10)), 'XXVIII eilinis sekmadienis');
    expect(name(d(2026, 11, 29)), 'I advento sekmadienis');
    expect(name(d(2026, 12, 1)), 'I advento savaitės antradienis');
    expect(name(d(2026, 12, 18)), 'Gruodžio 18 diena');
    expect(name(d(2026, 2, 18)), 'Pelenų trečiadienis (Pelenė)');
    expect(name(d(2026, 2, 19)), 'Ketvirtadienis po Pelenės');
    expect(name(d(2026, 2, 22)), 'I Gavėnios sekmadienis');
    expect(name(d(2026, 2, 23)), 'I Gavėnios savaitės pirmadienis');
    expect(name(d(2026, 3, 29)), 'Kristaus Kančios (Verbų) sekmadienis');
    expect(name(d(2026, 3, 30)), 'Didysis Pirmadienis');
    expect(name(d(2026, 4, 2)), 'Didysis Ketvirtadienis');
    expect(name(d(2026, 4, 3)), 'Didysis Penktadienis');
    expect(name(d(2026, 4, 4)), 'Didysis Šeštadienis');
    expect(
      name(d(2026, 4, 5)),
      'Viešpaties Jėzaus Kristaus Prisikėlimas (Velykos)',
    );
    expect(name(d(2026, 4, 6)), 'Velykų antroji diena');
    expect(name(d(2026, 4, 14)), 'II Velykų savaitės antradienis');
    expect(
      name(d(2027, 4, 4)),
      'II Velykų sekmadienis – Atvelykis (Dievo Gailestingumo sekmadienis)',
    );
    expect(name(d(2026, 5, 10)), 'VI Velykų sekmadienis');
    expect(name(d(2026, 5, 24)), 'Šventosios Dvasios Atsiuntimas (Sekminės)');
    expect(name(d(2026, 5, 31)), 'Švenčiausioji Trejybė');
    expect(name(d(2026, 6, 12)), 'Švč. Jėzaus Širdis');
    expect(name(d(2026, 12, 27)), 'Šventoji Šeima: Jėzus, Marija ir Juozapas');
    expect(name(d(2027, 1, 10)), 'Kristaus Krikštas');
    expect(name(d(2026, 12, 29)), 'Kalėdų penktoji diena');
    expect(name(d(2026, 12, 31)), 'Kalėdų septintoji diena');
    expect(name(d(2027, 1, 3)), 'II sekmadienis po Kalėdų');
    expect(name(d(2027, 1, 4)), 'Sausio 4 diena');
    expect(
      name(d(2026, 11, 22)),
      'Kristus, Visatos Valdovas (Kristus Karalius)',
    );
    // Lietuva: Šeštinės ir Devintinės sekmadienį (lk.katalikai.lt 2026).
    for (final code in lithuanian) {
      expect(
        name(d(2026, 5, 17), _rules(code)),
        'Kristaus Žengimas į dangų (Šeštinės)',
      );
      expect(
        name(d(2026, 6, 7), _rules(code)),
        'Švč. Kristaus Kūnas ir Kraujas (Devintinės)',
      );
      expect(
        name(d(2027, 1, 6), _rules(code)),
        'Kristaus Apsireiškimas (Trys Karaliai)',
      );
    }
  });

  test('national_calendar_dates_and_grades_from_the_research', () {
    const lt = 'LT';
    LiturgicalDay day(DateTime x) =>
        dayOf(x, santoral, rules: _rules(lt), labels: labels);
    String main(DateTime x) => day(x).main.id;
    List<String> all(DateTime x) {
      final l = day(x);
      return [l.main.id, ...l.optional.map((c) => c.id)];
    }

    // Datas conferidas nas páginas diárias do lk.katalikai.lt (2026/2027) e
    // no "Visuotinis Romos kalendorius Lietuvoje" (docs/pesquisa/lt/).
    expect(main(d(2026, 1, 27)), 'jurgis_matulaitis_bishop');
    expect(day(d(2026, 1, 27)).main.rank, Rank.memorial);
    expect(all(d(2027, 1, 29)), contains('angela_merici_virgin'));
    expect(all(d(2027, 1, 27)), isNot(contains('angela_merici_virgin')));
    const cm =
        'cyril_constantine_the_philosopher_monk_and_methodius_michael_of_thessaloniki_bishop';
    expect(main(d(2026, 2, 14)), cm);
    expect(day(d(2026, 2, 14)).main.rank, Rank.feast);
    expect(main(d(2026, 3, 4)), 'casimir_of_poland');
    expect(day(d(2026, 3, 4)).main.rank, Rank.solemnity);
    expect(main(d(2027, 3, 4)), 'casimir_of_poland');
    expect(main(d(2026, 4, 23)), 'george_of_lydda_martyr');
    expect(main(d(2026, 4, 24)), 'adalbert_of_prague_bishop');
    expect(all(d(2027, 4, 26)), contains('fidelis_of_sigmaringen_priest'));
    expect(
      all(d(2027, 4, 24)),
      isNot(contains('fidelis_of_sigmaringen_priest')),
    );
    expect(main(d(2026, 4, 29)), 'catherine_of_siena_virgin');
    expect(day(d(2026, 4, 29)).main.rank, Rank.feast);
    expect(all(d(2028, 5, 16)), contains('andrew_bobola_priest_martyr'));
    // Ketvirtadienį po Sekminių: 28/5/2026 e 20/5/2027.
    expect(main(d(2026, 5, 28)), 'jesus_christ_eternal_high_priest');
    expect(main(d(2027, 5, 20)), 'jesus_christ_eternal_high_priest');
    expect(main(d(2026, 7, 2)), 'our_lady_queen_of_families');
    expect(day(d(2026, 7, 2)).main.rank, Rank.feast);
    expect(main(d(2026, 7, 11)), 'benedict_of_nursia_abbot');
    expect(main(d(2026, 7, 23)), 'bridget_of_sweden_religious');
    expect(main(d(2027, 8, 9)), 'teresa_benedicta_of_the_cross_stein_virgin');
    expect(all(d(2027, 8, 17)), contains('hyacinth_odrowaz_priest'));
    expect(main(d(2026, 9, 8)), 'nativity_of_the_blessed_virgin_mary');
    expect(day(d(2026, 9, 8)).main.rank, Rank.solemnity);
    expect(main(d(2026, 10, 5)), 'faustina_kowalska_virgin');
    expect(day(d(2026, 10, 5)).main.rank, Rank.memorial);
    expect(all(d(2027, 10, 19)), isNot(contains('peter_of_alcantara_priest')));
    expect(all(d(2027, 11, 16)), isNot(contains('margaret_of_scotland')));
    expect(all(d(2026, 11, 14)), contains('margaret_of_scotland'));
    expect(all(d(2026, 11, 14)), contains('gertrude_the_great_virgin'));
    expect(main(d(2026, 11, 16)), 'our_lady_mother_of_mercy');
    expect(day(d(2026, 11, 16)).main.rank, Rank.solemnity);
    expect(main(d(2026, 11, 20)), 'rafal_kalinowski');
    // No calendário romano, nada disso.
    expect(
      dayOf(
        d(2026, 11, 16),
        santoral,
        rules: romanRules,
        labels: labels,
      ).main.id,
      isNot('our_lady_mother_of_mercy'),
    );
  });

  test('santoral_names_cover_all_ids', () {
    for (final e in santoral.entries) {
      expect(names[e.id]?.trim(), isNotEmpty, reason: e.id);
    }
  });

  test(
    'lt_labels_name_every_day_2024_2032_in_LT_and_ROMANO',
    () {
      var checked = 0;
      for (final code in [...lithuanian, 'ROMANO']) {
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

  test('every_proper_id_of_LT_has_lithuanian_and_portuguese_names', () {
    for (final code in lithuanian) {
      final proper =
          _json('assets/conteudo/calendarios/$code.json')['propio'] as List;
      final pt = _json('assets/conteudo/calendarios/nomes_pt.$code.json');
      expect(proper, isNotEmpty);
      for (final e in proper) {
        final id = e['id'] as String;
        final n = labels.saint(id, e['nombre'] as String);
        expect(n.trim(), isNotEmpty, reason: '$code $id');
        expect(n, isNot(matches(_foreign)), reason: '$code $id: $n');
        expect((pt['$code.$id'] as String?)?.trim(), isNotEmpty, reason: id);
      }
    }
  });

  test('national_feasts_have_own_readings', () {
    for (final code in lithuanian) {
      for (final e in _rules(code).proper) {
        if (e.grade != 'solenidade' && e.grade != 'festa') continue;
        final kinds = table[e.readingKey]?.map((l) => l.kind).toSet();
        expect(kinds, contains(ReadingKind.gospel), reason: '$code ${e.id}');
        expect(kinds, contains(ReadingKind.first), reason: '$code ${e.id}');
      }
    }
  });

  test('national_day_is_never_without_readings_2026_2030', () {
    final falhas = <String>[];
    for (final code in lithuanian) {
      final rules = _rules(code);
      for (
        var x = d(2026, 1, 1);
        !x.isAfter(d(2030, 12, 31));
        x = d(x.year, x.month, x.day + 1)
      ) {
        final l = dayOf(x, santoral, rules: rules, labels: labels);
        final t = readingsFor(l, table);
        if (t == null || t.isEmpty) {
          falhas.add('$code ${x.toIso8601String().substring(0, 10)}');
        }
      }
    }
    expect(falhas, isEmpty);
  });

  test('idioma e calendário lituanos (o que o app faz de verdade)', () {
    AppLanguage lang(String l, [String? c]) =>
        resolveLanguage(device: Locale(l, c));
    String cal(String l, [String? c, String? manual]) => resolveCalendarCountry(
      lang: lang(l, c),
      device: Locale(l, c),
      manual: manual,
    );
    // Celular em lituano: o idioma é lt em qualquer país.
    for (final c in ['LT', 'LV', 'PL', 'GB', 'IE', 'NO', 'DE', null]) {
      expect(lang('lt', c), AppLanguage.lt, reason: '$c');
    }
    expect(cal('lt', 'LT'), 'LT');
    // Lituano no Reino Unido, na Irlanda, na Letônia ou sem país: romano.
    expect(cal('lt', 'GB'), 'ROMANO');
    expect(cal('lt', 'IE'), 'ROMANO');
    expect(cal('lt', 'LV'), 'ROMANO');
    expect(cal('lt'), 'ROMANO');
    // Russo, bielorrusso, ucraniano ou letão na Lituânia: lt e o calendário
    // LT.
    for (final l in ['ru', 'be', 'uk', 'lv']) {
      expect(lang(l, 'LT'), AppLanguage.lt, reason: l);
      expect(cal(l, 'LT'), 'LT', reason: l);
    }
    // Polonês na Lituânia: o polonês é idioma do app, fica pl; LT não é
    // país do pl, então o calendário é o romano.
    expect(lang('pl', 'LT'), AppLanguage.pl);
    expect(cal('pl', 'LT'), 'ROMANO');
    // Russo fora da Lituânia (ou sem país): inglês, como o app faz.
    expect(lang('ru', 'RU'), AppLanguage.en);
    expect(lang('ru'), AppLanguage.en);
    // Inglês ou alemão na Lituânia: o idioma do celular e o romano.
    expect(lang('en', 'LT'), AppLanguage.en);
    expect(cal('en', 'LT'), 'ROMANO');
    expect(lang('de', 'LT'), AppLanguage.de);
    expect(cal('de', 'LT'), 'ROMANO');
    // A escolha manual vale com qualquer idioma.
    expect(cal('en', 'US', 'LT'), 'LT');
    expect(cal('lt', 'GB', 'LT'), 'LT');
  });

  test('lithuanian_readings_url_and_refs', () {
    for (final c in ['LT', 'ROMANO', null]) {
      expect(readingsUrlFor(AppLanguage.lt, c), 'https://lk.katalikai.lt/');
    }
    expect(readingRefFor(AppLanguage.lt, 'Jo 3,16-18'), 'Jn 3, 16–18');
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
    await c.read(santoralNamesLtProvider.future);
    return c;
  }

  test('app in Lithuanian loads LT (not null, not Roman)', () async {
    final c = await container('lt', 'LT');
    final rules = c.read(calendarRulesProvider);
    expect(rules, isNotNull);
    expect(rules!.code, 'LT');
    final day = c.read(liturgicalDayProvider('2027-03-04'))!;
    expect(day.main.rank, Rank.solemnity);
    expect(day.main.name, startsWith('Šv. Kazimieras'));
    final readings = await c.read(readingsTableProvider.future);
    expect(readingsFor(day, readings), isNotEmpty);
    expect(
      c.read(liturgicalDayProvider('2026-11-16'))!.main.name,
      startsWith('Švč. Mergelė Marija, Gailestingumo Motina'),
    );
    expect(
      c.read(liturgicalDayProvider('2027-01-11'))!.main.name,
      'I eilinės savaitės pirmadienis',
    );
    final roman = await container('lt', 'ROMANO');
    expect(
      roman.read(liturgicalDayProvider('2027-12-08'))!.main.name,
      names['immaculate_conception_of_the_blessed_virgin_mary'],
    );
  });

  test('lt_saint_card_matches_proper_celebration_of_the_country', () async {
    final saints = parseSaints(
      File('assets/conteudo/lt/santos.json').readAsStringSync(),
    );
    // Compara as 3 primeiras letras da 1ª palavra depois do título.
    String head(String n) {
      final w = n
          .split(',')
          .first
          .split(' ')
          .where((x) => !RegExp(r'^(Šv\.|Pal\.|Švč\.|Mūsų)$').hasMatch(x))
          .toList();
      final first = w.isEmpty ? n : w.first;
      return first.length < 3 ? first : first.substring(0, 3);
    }

    for (final code in lithuanian) {
      final c = await container('lt', code);
      final propio = {
        for (final p
            in (_json('assets/conteudo/calendarios/$code.json')['propio']
                    as List)
                .cast<Map<String, dynamic>>())
          p['id'] as String,
      };
      var checked = 0;
      for (final y in [2026, 2027]) {
        for (var i = 0; i < 365; i++) {
          final date = DateTime.utc(y, 1, 1).add(Duration(days: i));
          final key =
              '$y-${date.month.toString().padLeft(2, '0')}-'
              '${date.day.toString().padLeft(2, '0')}';
          final main = c.read(liturgicalDayProvider(key))!.main;
          if (main.rank == Rank.weekday ||
              main.rank == Rank.sunday ||
              main.rank == Rank.optionalMemorial ||
              !propio.contains(main.id)) {
            continue;
          }
          final saint =
              saints.forKey('$code.${main.id}') ?? saints.forDate(date);
          final a = head(saint!.name);
          final b = head(main.name);
          expect(
            a == b,
            isTrue,
            reason: '$code $key: ${saint.name} != ${main.name}',
          );
          checked++;
        }
      }
      expect(checked, greaterThanOrEqualTo(20), reason: code);
    }
  });
}
