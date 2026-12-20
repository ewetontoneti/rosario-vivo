import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/labels_sk.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';
import 'package:rosario_vivo/features/liturgy/refs_sk.dart';
import 'package:rosario_vivo/features/prayers/prayers_content.dart';

import '../../helpers/app_harness.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

const _readingFiles = [
  'assets/conteudo/leituras.json',
  'assets/conteudo/leituras_propias.json',
  'assets/conteudo/leituras_propias.sk.json',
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
  r'\b(Saint|Sainte|Notre|Dame|São|Nossa|Beato|Our Lady|Blessed|San|Santa|Santo|Hl\.|Heilige|Nuestra Señora|Madonna)\b|Św\.|\bSt\.',
  unicode: true,
);

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final names = _json(
    'assets/conteudo/sk/santoral_names.json',
  ).cast<String, String>();
  final table = _readingsOf(_readingFiles);
  const slovak = ['SK'];
  final labels = SkLabels(names);

  test('refSk_converts_books_like_the_Slovak_lectionary', () {
    expect(refSk('Jo 3,16-18'), 'Jn 3, 16-18');
    expect(refSk('At 2,1-11'), 'Sk 2, 1-11');
    expect(refSk('Rm 8,31b-39'), 'Rim 8, 31b-39');
    expect(refSk('Lc 1,26-38'), 'Lk 1, 26-38');
    expect(refSk('Mc 16,15-20'), 'Mk 16, 15-20');
    expect(refSk('Gn 49,2.8-10'), 'Gn 49, 2. 8-10');
    expect(refSk('Ap 11,19a; 12,1-6a.10ab'), 'Zjv 11, 19a; 12, 1-6a. 10ab');
    expect(refSk('1Cor 7,25-35'), '1 Kor 7, 25-35');
    expect(refSk('1 Jo 4,7-16'), '1 Jn 4, 7-16');
    expect(refSk('1Rs 8,22-23.27-30'), '1 Kr 8, 22-23. 27-30');
    expect(refSk('3Jo 5-8'), '3 Jn 5-8');
    expect(refSk('1Ts 5,16-24'), '1 Sol 5, 16-24');
    expect(refSk('Pr 2,1-9'), 'Prís 2, 1-9');
    expect(refSk('Is 7,10-14'), 'Iz 7, 10-14');
    expect(refSk('Jn 3,1-10'), 'Jon 3, 1-10');
    expect(refSk('Hb 10,4-10'), 'Hebr 10, 4-10');
    expect(refSk('Eclo 3,2-6'), 'Sir 3, 2-6');
    expect(
      refSk('Mt 1,16.18-21.24a ou Lc 2,41-51'),
      'Mt 1, 16. 18-21. 24a alebo Lk 2, 41-51',
    );
  });

  test('refSk_psalms_use_the_hebrew_number_of_the_Slovak_lectionary', () {
    // lc.kbs.sk: "Ž 72, 1-2. 7-8..." e o refrão "Odp.: porov. 11".
    expect(
      refSk('Sl 71(72),1-2.12-13.18-19 (R. 7)'),
      'Ž 72, 1-2. 12-13. 18-19 (Odp.: 7)',
    );
    expect(refSk('Sl 113A(114),1-2.3-4'), 'Ž 114, 1-2. 3-4');
    expect(
      refSk('Sl 116(117),1-2 (R. Mc 16,15)'),
      'Ž 117, 1-2 (Odp.: Mk 16, 15)',
    );
  });

  test('refSk_handles_odd_spellings_of_the_data', () {
    expect(refSk('Sl 32(33),1-2 (R 33a)'), 'Ž 33, 1-2 (Odp.: 33a)');
    expect(refSk('Sl 18(19),2-5 (R:.1)'), 'Ž 19, 2-5 (Odp.: 1)');
    expect(refSk('Sl 18(19),2-5 (R . 1)'), 'Ž 19, 2-5 (Odp.: 1)');
    expect(refSk('Sl 33(34),2-9 (R. cf.18a)'), 'Ž 34, 2-9 (Odp.: porov. 18a)');
    expect(refSk('Sl 33(34),2-9 (R. cf 18a)'), 'Ž 34, 2-9 (Odp.: porov. 18a)');
    expect(refSk('Sl 23(24),l-2'), 'Ž 24, 1-2');
    expect(refSk('Eclo 24,1-4 (gr. 1-2)'), 'Sir 24, 1-4 (gr. 1-2)');
    expect(refSk('Eclo 15,16-21 (gr.15-20)'), 'Sir 15, 16-21 (gr. 15-20)');
    expect(refSk('Sl 113A(114),1-2'), 'Ž 114, 1-2');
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
          final out = refSk(ref);
          n++;
          final book = RegExp(
            r'^(\d )?[A-ZÁČĎÉÍĽŇÓŠŤÚÝŽ][A-Za-záäčďéíĺľňóôŕšťúýž]*',
          ).firstMatch(out.replaceFirst(RegExp(r'^alebo\s+'), ''))?.group(0);
          if (!slovakBookAbbreviations.contains(book) ||
              RegExp(
                r'\d[(\[]\d|\bSl\b|\bou\b|\(R[\s.:]|\b[Cc]f\b|,l-|\d,\d|\(gr\.\d',
              ).hasMatch(out)) {
            bad.add('${e.key}: $ref -> $out');
          }
        }
      }
    }
    expect(n, greaterThan(1000));
    expect(bad, isEmpty);
  });

  test('sk_labels_basic_names', () {
    String name(DateTime x, [CalendarRules? r]) =>
        dayOf(x, santoral, rules: r ?? romanRules, labels: labels).main.name;
    // Formas das páginas diárias do lc.kbs.sk (2026 e 2027).
    expect(name(d(2026, 12, 25)), 'Narodenie Pána');
    expect(name(d(2027, 1, 1)), 'Panny Márie Bohorodičky');
    expect(name(d(2027, 1, 6)), 'Zjavenie Pána');
    expect(name(d(2026, 1, 12)), 'Pondelok 1. týždňa v Cezročnom období');
    expect(name(d(2026, 11, 26)), 'Štvrtok 34. týždňa v Cezročnom období');
    expect(name(d(2027, 10, 10)), '28. nedeľa v Cezročnom období');
    expect(name(d(2026, 11, 29)), '1. adventná nedeľa');
    expect(name(d(2026, 12, 1)), 'Utorok po 1. adventnej nedeli');
    expect(name(d(2026, 12, 18)), 'Piatok po 3. adventnej nedeli');
    expect(name(d(2026, 2, 18)), 'Popolcová streda');
    expect(name(d(2026, 2, 19)), 'Štvrtok po Popolcovej strede');
    expect(name(d(2026, 2, 22)), '1. pôstna nedeľa');
    expect(name(d(2026, 2, 23)), 'Pondelok po 1. pôstnej nedeli');
    expect(
      name(d(2026, 3, 29)),
      'Palmová (Kvetná) nedeľa – Nedeľa utrpenia Pána',
    );
    expect(name(d(2026, 3, 30)), 'Pondelok Svätého týždňa');
    expect(name(d(2026, 4, 6)), 'Pondelok vo Veľkonočnej oktáve');
    expect(name(d(2026, 4, 14)), 'Utorok po 2. veľkonočnej nedeli');
    expect(
      name(d(2027, 4, 4)),
      '2. veľkonočná nedeľa alebo Nedeľa Božieho milosrdenstva',
    );
    expect(name(d(2026, 5, 10)), '6. veľkonočná nedeľa');
    expect(name(d(2026, 5, 24)), 'Zoslanie Ducha Svätého');
    expect(name(d(2026, 12, 29)), 'Piaty deň v oktáve narodenia Pána');
    expect(name(d(2026, 12, 31)), 'Siedmy deň v oktáve narodenia Pána');
    expect(name(d(2027, 1, 3)), '2. nedeľa po narodení Pána');
    expect(name(d(2027, 1, 4)), 'Pondelok vo Vianočnom období');
    expect(
      name(d(2026, 11, 22)),
      'Nášho Pána Ježiša Krista, Kráľa neba i zeme',
    );
    // Slovensko: Nanebovstúpenie a Kristovo Telo vo štvrtok (lc.kbs.sk 2026).
    for (final code in slovak) {
      expect(name(d(2026, 5, 14), _rules(code)), 'Nanebovstúpenie Pána');
      expect(
        name(d(2026, 6, 4), _rules(code)),
        'Najsvätejšieho Kristovho Tela a Krvi',
      );
      expect(name(d(2027, 1, 6), _rules(code)), 'Zjavenie Pána');
    }
  });

  test('national_calendar_dates_and_grades_from_the_research', () {
    const sk = 'SK';
    LiturgicalDay day(DateTime x) =>
        dayOf(x, santoral, rules: _rules(sk), labels: labels);
    String main(DateTime x) => day(x).main.id;
    List<String> all(DateTime x) {
      final l = day(x);
      return [l.main.id, ...l.optional.map((c) => c.id)];
    }

    // Todas as datas conferidas nas páginas diárias do lc.kbs.sk (2026/2027).
    expect(main(d(2026, 4, 23)), 'adalbert_of_prague_bishop');
    expect(all(d(2026, 4, 24)), contains('george_of_lydda_martyr'));
    expect(all(d(2026, 4, 23)), isNot(contains('george_of_lydda_martyr')));
    expect(main(d(2026, 4, 29)), 'catherine_of_siena_virgin');
    expect(day(d(2026, 4, 29)).main.rank, Rank.feast);
    expect(all(d(2026, 5, 4)), contains('florian_martyr'));
    expect(all(d(2026, 5, 11)), contains('sara_salkahazi_virgin_martyr'));
    expect(main(d(2026, 5, 16)), 'john_nepomucene_priest_martyr');
    // Štvrtok po Zoslaní Ducha Svätého: 28/5/2026 e 20/5/2027.
    expect(main(d(2026, 5, 28)), 'jesus_christ_eternal_high_priest');
    expect(main(d(2027, 5, 20)), 'jesus_christ_eternal_high_priest');
    // Návšteva Panny Márie em 2/7 (não em 31/5).
    expect(main(d(2026, 7, 2)), 'visitation_of_mary');
    expect(all(d(2027, 5, 31)), isNot(contains('visitation_of_mary')));
    // Cyril a Metod: slávnosť 5/7, mesmo no domingo (2026); 14/2 sem nada.
    const cm =
        'cyril_constantine_the_philosopher_monk_and_methodius_michael_of_thessaloniki_bishop';
    expect(main(d(2026, 7, 5)), cm);
    expect(main(d(2027, 7, 5)), cm);
    expect(day(d(2027, 7, 5)).main.rank, Rank.solemnity);
    expect(all(d(2027, 2, 14)), isNot(contains(cm)));
    expect(all(d(2026, 7, 7)), contains('anthony_zaccaria_priest'));
    expect(main(d(2026, 7, 11)), 'benedict_of_nursia_abbot');
    expect(main(d(2026, 7, 17)), 'andrew_zorard_and_benedict_hermits');
    expect(main(d(2026, 7, 23)), 'bridget_of_sweden_religious');
    expect(main(d(2026, 7, 27)), 'gorazd_and_companions');
    expect(all(d(2026, 7, 30)), contains('zdenka_schelingova_virgin_martyr'));
    expect(main(d(2027, 8, 9)), 'teresa_benedicta_of_the_cross_stein_virgin');
    expect(all(d(2026, 8, 18)), contains('helena_empress'));
    expect(main(d(2026, 9, 7)), 'kosice_martyrs');
    expect(main(d(2026, 9, 15)), 'our_lady_of_sorrows');
    expect(day(d(2026, 9, 15)).main.rank, Rank.solemnity);
    expect(all(d(2026, 10, 16)), contains('gallus_monk'));
    expect(all(d(2027, 10, 25)), contains('maurus_of_pecs_bishop'));
    expect(all(d(2026, 12, 4)), contains('barbara_martyr'));
    // No calendário romano, nada disso.
    expect(
      dayOf(d(2026, 9, 7), santoral, rules: romanRules, labels: labels).main.id,
      isNot('kosice_martyrs'),
    );
  });

  test('santoral_names_cover_all_ids', () {
    for (final e in santoral.entries) {
      expect(names[e.id]?.trim(), isNotEmpty, reason: e.id);
    }
  });

  test(
    'sk_labels_name_every_day_2024_2032_in_SK_and_ROMANO',
    () {
      var checked = 0;
      for (final code in [...slovak, 'ROMANO']) {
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

  test('every_proper_id_of_SK_has_slovak_and_portuguese_names', () {
    for (final code in slovak) {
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
    for (final code in slovak) {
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
    for (final code in slovak) {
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

  test('idioma e calendário eslovacos (o que o app faz de verdade)', () {
    AppLanguage lang(String l, [String? c]) =>
        resolveLanguage(device: Locale(l, c));
    String cal(String l, [String? c, String? manual]) => resolveCalendarCountry(
      lang: lang(l, c),
      device: Locale(l, c),
      manual: manual,
    );
    // Celular em eslovaco: o idioma é sk em qualquer país.
    for (final c in ['SK', 'CZ', 'HU', 'AT', 'DE', null]) {
      expect(lang('sk', c), AppLanguage.sk, reason: '$c');
    }
    expect(cal('sk', 'SK'), 'SK');
    // Eslovaco na Tchéquia, na Áustria ou sem país: calendário romano.
    expect(cal('sk', 'CZ'), 'ROMANO');
    expect(cal('sk', 'AT'), 'ROMANO');
    expect(cal('sk'), 'ROMANO');
    // Tcheco, russo ou ucraniano na Eslováquia: sk e o calendário SK.
    for (final l in ['cs', 'ru', 'uk']) {
      expect(lang(l, 'SK'), AppLanguage.sk, reason: l);
      expect(cal(l, 'SK'), 'SK', reason: l);
    }
    // Húngaro na Eslováquia: o húngaro é idioma do app, fica hu; SK não é
    // país do hu, então o calendário é o romano.
    expect(lang('hu', 'SK'), AppLanguage.hu);
    expect(cal('hu', 'SK'), 'ROMANO');
    // Tcheco fora da Eslováquia (ou sem país): inglês, como o app faz.
    expect(lang('cs', 'CZ'), AppLanguage.en);
    expect(lang('cs'), AppLanguage.en);
    // Inglês ou alemão na Eslováquia: o idioma do celular e o romano.
    expect(lang('en', 'SK'), AppLanguage.en);
    expect(cal('en', 'SK'), 'ROMANO');
    expect(lang('de', 'SK'), AppLanguage.de);
    expect(cal('de', 'SK'), 'ROMANO');
    // A escolha manual vale com qualquer idioma.
    expect(cal('en', 'US', 'SK'), 'SK');
    expect(cal('sk', 'CZ', 'SK'), 'SK');
  });

  test('slovak_readings_url_and_refs', () {
    for (final c in ['SK', 'ROMANO', null]) {
      expect(readingsUrlFor(AppLanguage.sk, c), 'https://lc.kbs.sk/');
    }
    expect(readingRefFor(AppLanguage.sk, 'Jo 3,16-18'), 'Jn 3, 16-18');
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
    await c.read(santoralNamesSkProvider.future);
    return c;
  }

  test('app in Slovak loads SK (not null, not Roman)', () async {
    final c = await container('sk', 'SK');
    final rules = c.read(calendarRulesProvider);
    expect(rules, isNotNull);
    expect(rules!.code, 'SK');
    final day = c.read(liturgicalDayProvider('2027-07-05'))!;
    expect(day.main.rank, Rank.solemnity);
    expect(day.main.name, startsWith('Svätých Cyrila'));
    final readings = await c.read(readingsTableProvider.future);
    expect(readingsFor(day, readings), isNotEmpty);
    expect(
      c.read(liturgicalDayProvider('2026-09-15'))!.main.name,
      startsWith('Sedembolestn'),
    );
    expect(
      c.read(liturgicalDayProvider('2027-01-11'))!.main.name,
      'Pondelok 1. týždňa v Cezročnom období',
    );
    final roman = await container('sk', 'ROMANO');
    expect(
      roman.read(liturgicalDayProvider('2027-12-08'))!.main.name,
      names['immaculate_conception_of_the_blessed_virgin_mary'],
    );
  });

  test('sk_saint_card_matches_proper_celebration_of_the_country', () async {
    final saints = parseSaints(
      File('assets/conteudo/sk/santos.json').readAsStringSync(),
    );
    // Nome do santo no nominativo ("Sv. Katarína Sienská") e o do dia no
    // genitivo, como o lc.kbs.sk ("Svätej Kataríny Sienskej"): compara as 3
    // primeiras letras da 1ª palavra depois do título.
    String head(String n) {
      final w = n
          .split(',')
          .first
          .split(' ')
          .where(
            (x) => !RegExp(
              r'^(Sv\S*|Bl\S*|Nášho|Pána|Panna|Panny|[Pp]reblahoslaven\S*|Návšteva)$',
              unicode: true,
            ).hasMatch(x),
          )
          .toList();
      final first = w.isEmpty ? n : w.first;
      return first.length < 3 ? first : first.substring(0, 3);
    }

    for (final code in slovak) {
      final c = await container('sk', code);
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
