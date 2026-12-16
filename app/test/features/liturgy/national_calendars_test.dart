import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/calendar.dart';
import 'package:rosario_vivo/features/liturgy/readings.dart';
import 'package:rosario_vivo/features/liturgy/rules_loader.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

CalendarRules rulesOf(String code) => rulesFromJson(
  File('assets/conteudo/calendarios/$code.json').readAsStringSync(),
);

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final table = parseReadings(
    File('assets/conteudo/leituras.json').readAsStringSync(),
  );
  final mx = rulesOf('MX');
  final co = rulesOf('CO');
  final ar = rulesOf('AR');
  final es = rulesOf('ES');
  final pe = rulesOf('PE');
  final us = rulesOf('US');
  LiturgicalDay day(CalendarRules r, int y, int m, int dd) =>
      dayOf(d(y, m, dd), santoral, rules: r, labels: const PtLabels());

  void expectDay(
    CalendarRules r,
    int y,
    int m,
    int dd,
    String id,
    Rank rank, {
    String? why,
  }) {
    final l = day(r, y, m, dd);
    expect(
      [l.main.id, l.main.rank],
      [id, rank],
      reason: '${r.code} $y-$m-$dd ${why ?? ''}',
    );
  }

  test('roman_has_no_brazil_only', () {
    for (
      var x = d(2026, 1, 1);
      x.year <= 2030;
      x = d(x.year, x.month, x.day + 1)
    ) {
      final l = dayOf(x, santoral, rules: romanRules);
      final ids = [l.main.id, ...l.optional.map((c) => c.id)];
      expect(ids.where(brazilOnlyIds.contains), isEmpty, reason: '$x');
    }
    // Santo Efrém volta para 9/6 (facultativa), Aparecida some de 12/10.
    final eph = dayOf(d(2027, 6, 9), santoral, rules: romanRules);
    expect(eph.optional.map((c) => c.id), contains('ephrem_the_syrian_deacon'));
    expect(
      dayOf(d(2027, 10, 12), santoral, rules: romanRules).main.id,
      isNot('our_lady_of_aparecida'),
    );
  }, timeout: const Timeout(Duration(minutes: 2)));

  test(
    'every_country_json_has_no_brazil_only',
    () {
      for (final code in kSpanishCountries) {
        final r = rulesOf(code);
        expect(r.removed.containsAll(brazilOnlyIds), isTrue, reason: code);
        for (
          var x = d(2026, 1, 1);
          x.year <= 2028;
          x = d(x.year, x.month, x.day + 1)
        ) {
          final l = dayOf(x, santoral, rules: r);
          final own = {for (final p in r.proper) p.id};
          expect(
            brazilOnlyIds.contains(l.main.id) && !own.contains(l.main.id),
            isFalse,
            reason: '$code $x',
          );
        }
      }
    },
    timeout: const Timeout(Duration(minutes: 2)),
  );

  test('brazil_rules_untouched_by_loader', () {
    expect(rulesForCode('BR'), same(brazilRules));
    expect(dayOf(d(2027, 10, 12), santoral).main.id, 'our_lady_of_aparecida');
  });

  test('mx_known_days', () {
    expectDay(mx, 2026, 12, 12, 'our_lady_of_guadalupe', Rank.solemnity);
    expectDay(mx, 2027, 12, 12, 'advent_3_sunday', Rank.sunday);
    expectDay(mx, 2028, 12, 12, 'our_lady_of_guadalupe', Rank.solemnity);
    expectDay(mx, 2026, 2, 5, 'felipe_de_jesus', Rank.feast);
    expectDay(mx, 2027, 2, 5, 'felipe_de_jesus', Rank.feast);
    expectDay(mx, 2026, 10, 24, 'rafael_guizar_y_valencia', Rank.feast);
    expectDay(mx, 2026, 1, 4, 'epiphany', Rank.solemnity);
    expectDay(mx, 2026, 5, 17, 'ascension_of_the_lord', Rank.solemnity);
    expectDay(mx, 2026, 6, 4, 'corpus_christi', Rank.solemnity);
    expectDay(mx, 2027, 5, 9, 'ascension_of_the_lord', Rank.solemnity);
    expectDay(mx, 2026, 7, 16, 'our_lady_of_mount_carmel', Rank.memorial);
    expectDay(
      mx,
      2026,
      5,
      21,
      'christopher_magallanes_priest_and_companions_martyrs',
      Rank.memorial,
    );
  });

  test('ar_known_days', () {
    expectDay(ar, 2026, 5, 8, 'our_lady_of_lujan', Rank.solemnity);
    expectDay(ar, 2027, 5, 8, 'our_lady_of_lujan', Rank.solemnity);
    expectDay(ar, 2026, 1, 6, 'epiphany', Rank.solemnity);
    expectDay(ar, 2026, 5, 17, 'ascension_of_the_lord', Rank.solemnity);
    expectDay(ar, 2026, 6, 7, 'corpus_christi', Rank.solemnity);
    expectDay(ar, 2026, 12, 12, 'our_lady_of_guadalupe', Rank.feast);
    expectDay(ar, 2026, 7, 9, 'our_lady_of_itati', Rank.memorial);
    expectDay(ar, 2026, 4, 27, 'turibius_of_mogrovejo_bishop', Rank.feast);
    expectDay(
      ar,
      2026,
      11,
      17,
      'roch_gonzalez_alphonsus_rodriguez_and_john_del_castillo_priests',
      Rank.memorial,
    );
  });

  test('rose_of_lima_by_country', () {
    // MX e AR: festa em 30/8; CO: festa em 23/8; US e ES: facultativa em 23/8.
    expectDay(mx, 2028, 8, 30, 'rose_of_lima_virgin', Rank.feast);
    expectDay(ar, 2027, 8, 30, 'rose_of_lima_virgin', Rank.feast);
    expectDay(co, 2027, 8, 23, 'rose_of_lima_virgin', Rank.feast);
    expect(
      day(us, 2028, 8, 23).optional.map((c) => c.id),
      contains('rose_of_lima_virgin'),
    );
  });

  test('co_neri_moves_to_28_05', () {
    expectDay(co, 2027, 5, 28, 'philip_neri_priest', Rank.memorial);
  });

  test('es_isidore_and_avila', () {
    expectDay(es, 2028, 4, 26, 'isidore_of_seville_bishop', Rank.memorial);
    expectDay(es, 2028, 5, 10, 'john_of_avila_priest', Rank.memorial);
  });

  test('national_feasts_have_own_readings', () {
    final own = parseReadings(
      File('assets/conteudo/leituras_propias.json').readAsStringSync(),
    );
    final all = {...table, ...own};
    for (final code in kSpanishCountries) {
      final r = rulesOf(code);
      for (final e in r.proper) {
        if (e.grade != 'solenidade' && e.grade != 'festa') continue;
        final key = e.readingKey!;
        // A Transfiguração (SV: Divino Salvador) tem ciclo A/B/C: '0806.a'...
        final cycled = !all.containsKey(key) && all.containsKey('$key.a');
        final first = cycled ? '$key.a' : key;
        expect(all[first], isNotNull, reason: '$code ${e.id} $key');
        final kinds = all[first]!.map((l) => l.kind).toSet();
        expect(
          kinds,
          containsAll([
            ReadingKind.first,
            ReadingKind.psalm,
            ReadingKind.gospel,
          ]),
          reason: '$code ${e.id}',
        );
        // Em ano comum a celebração cai num dia sem domingo: usa a chave própria.
        for (final y in [2026, 2027, 2028]) {
          final l = day(r, y, e.month, e.day);
          if (l.main.id == e.id) {
            final used = readingsKeyFor(l, all)!;
            expect(
              cycled ? used.startsWith('$key.') : used == key,
              isTrue,
              reason: '$code ${e.id} $y $used',
            );
          }
        }
      }
    }
  });

  test('mx_guadalupe_2027_moves_to_13_with_own_readings', () {
    final own = parseReadings(
      File('assets/conteudo/leituras_propias.json').readAsStringSync(),
    );
    final all = {...table, ...own};
    expect(day(mx, 2027, 12, 12).main.id, 'advent_3_sunday');
    final g = day(mx, 2027, 12, 13);
    expect(g.main.id, 'our_lady_of_guadalupe');
    expect(g.main.rank, Rank.solemnity);
    final key = readingsKeyFor(g, all);
    expect(key, 'LATAM.our_lady_of_guadalupe');
    expect(all[key]!.first.ref, 'Zc 2,14-17');
  });

  test('co_known_days', () {
    expectDay(
      co,
      2026,
      7,
      9,
      'our_lady_of_the_rosary_of_chiquinquira',
      Rank.feast,
    );
    expectDay(
      co,
      2027,
      7,
      9,
      'our_lady_of_the_rosary_of_chiquinquira',
      Rank.feast,
    );
    expectDay(co, 2026, 1, 4, 'epiphany', Rank.solemnity);
    expectDay(co, 2026, 5, 17, 'ascension_of_the_lord', Rank.solemnity);
    expectDay(co, 2026, 6, 7, 'corpus_christi', Rank.solemnity);
    expectDay(co, 2026, 12, 12, 'our_lady_of_guadalupe', Rank.feast);
    expectDay(co, 2026, 5, 26, 'mariana_de_jesus_paredes', Rank.memorial);
    expectDay(co, 2026, 10, 9, 'louis_bertrand', Rank.memorial);
  });

  test('pe_known_days', () {
    expectDay(pe, 2026, 8, 30, 'rose_of_lima_virgin', Rank.solemnity);
    expectDay(pe, 2027, 8, 30, 'rose_of_lima_virgin', Rank.solemnity);
    expectDay(pe, 2028, 8, 30, 'rose_of_lima_virgin', Rank.solemnity);
    expectDay(pe, 2026, 11, 3, 'martin_de_porres_religious', Rank.solemnity);
    expectDay(pe, 2026, 10, 28, 'our_lord_of_miracles', Rank.feast);
    expectDay(pe, 2026, 10, 29, 'simon_and_jude_apostles', Rank.feast);
    expectDay(pe, 2026, 1, 4, 'epiphany', Rank.solemnity);
    expectDay(pe, 2026, 4, 27, 'turibius_of_mogrovejo_bishop', Rank.feast);
    expectDay(pe, 2026, 8, 23, 'ordinary_21_sunday', Rank.sunday);
  });

  test('es_known_days', () {
    expectDay(es, 2026, 7, 25, 'james_apostle', Rank.solemnity);
    expectDay(es, 2027, 7, 25, 'james_apostle', Rank.solemnity);
    expectDay(es, 2026, 10, 12, 'our_lady_of_the_pillar', Rank.feast);
    expectDay(es, 2027, 10, 12, 'our_lady_of_the_pillar', Rank.feast);
    expectDay(es, 2026, 1, 6, 'epiphany', Rank.solemnity);
    expectDay(es, 2026, 5, 17, 'ascension_of_the_lord', Rank.solemnity);
    expectDay(es, 2026, 4, 29, 'catherine_of_siena_virgin', Rank.feast);
    expectDay(es, 2026, 7, 11, 'benedict_of_nursia_abbot', Rank.feast);
    expectDay(
      es,
      2026,
      2,
      14,
      'cyril_constantine_the_philosopher_monk_and_methodius_michael_of_thessaloniki_bishop',
      Rank.feast,
    );
  });

  test('us_known_days', () {
    expectDay(us, 2026, 5, 17, 'ascension_of_the_lord', Rank.solemnity);
    expectDay(us, 2027, 5, 9, 'ascension_of_the_lord', Rank.solemnity);
    expectDay(us, 2026, 1, 4, 'epiphany', Rank.solemnity);
    expectDay(us, 2026, 6, 7, 'corpus_christi', Rank.solemnity);
    expectDay(us, 2026, 12, 12, 'our_lady_of_guadalupe', Rank.feast);
    expectDay(us, 2026, 1, 5, 'john_neumann', Rank.memorial);
    expectDay(us, 2026, 7, 14, 'kateri_tekakwitha', Rank.memorial);
    expectDay(us, 2026, 11, 13, 'frances_xavier_cabrini', Rank.memorial);
    expectDay(
      us,
      2026,
      10,
      19,
      'john_de_brebeuf_isaac_jogues_priests_and_companions_martyrs',
      Rank.memorial,
    );
  });

  test('other_countries_known_days', () {
    const s = Rank.solemnity, f = Rank.feast, m = Rank.memorial;
    const imm = 'immaculate_conception_of_the_blessed_virgin_mary';
    final cases = <(String, int, int, int, String, Rank)>[
      ('VE', 2026, 9, 11, 'our_lady_of_coromoto', s),
      ('VE', 2027, 9, 11, 'our_lady_of_coromoto', s),
      ('VE', 2026, 1, 6, 'epiphany', s),
      ('VE', 2026, 7, 16, 'our_lady_of_mount_carmel', f),
      ('EC', 2026, 1, 4, 'epiphany', s),
      ('EC', 2026, 5, 26, 'mariana_de_jesus_paredes', f),
      ('EC', 2027, 9, 24, 'our_lady_of_mercy', f),
      ('CL', 2026, 7, 16, 'our_lady_of_mount_carmel', s),
      ('CL', 2027, 7, 16, 'our_lady_of_mount_carmel', s),
      ('CL', 2026, 7, 13, 'teresa_de_los_andes', f),
      ('CL', 2026, 8, 18, 'alberto_hurtado', m),
      ('GT', 2026, 4, 24, 'hermano_pedro_de_san_jose_betancur', f),
      ('GT', 2027, 10, 7, 'our_lady_of_the_rosary', f),
      ('GT', 2026, 1, 15, 'cristo_de_esquipulas', m),
      ('BO', 2026, 6, 4, 'corpus_christi', s),
      ('BO', 2027, 5, 27, 'corpus_christi', s),
      ('BO', 2026, 7, 16, 'our_lady_of_mount_carmel', s),
      ('BO', 2026, 7, 6, 'nazaria_ignacia_march_mesa', f),
      ('CR', 2026, 8, 2, 'our_lady_of_the_angels', s),
      ('CR', 2027, 8, 2, 'our_lady_of_the_angels', s),
      ('CR', 2026, 5, 15, 'isidore_the_farmer', f),
      ('PA', 2026, 9, 9, 'our_lady_of_la_antigua', s),
      ('PA', 2027, 9, 9, 'our_lady_of_la_antigua', s),
      ('PR', 2026, 11, 19, 'our_lady_of_divine_providence', s),
      ('PR', 2027, 11, 19, 'our_lady_of_divine_providence', s),
      ('PR', 2026, 10, 20, 'junipero_serra', m),
      ('DO', 2026, 1, 21, 'our_lady_of_altagracia', s),
      ('DO', 2027, 1, 21, 'our_lady_of_altagracia', s),
      ('HN', 2026, 2, 3, 'our_lady_of_suyapa', s),
      ('HN', 2027, 2, 3, 'our_lady_of_suyapa', s),
      ('SV', 2026, 8, 6, 'transfiguration_of_the_lord', s),
      ('SV', 2026, 11, 21, 'our_lady_of_peace', s),
      ('UY', 2026, 11, 8, 'our_lady_of_the_thirty_three', s),
      ('UY', 2027, 11, 8, 'our_lady_of_the_thirty_three', s),
      ('NI', 2026, 12, 8, imm, s),
      ('NI', 2030, 12, 8, imm, s),
      ('PY', 2026, 12, 8, imm, s),
      ('GQ', 2027, 12, 8, imm, s),
      ('HN', 2026, 5, 17, 'ascension_of_the_lord', s),
      ('PY', 2026, 6, 7, 'corpus_christi', s),
      ('DO', 2026, 6, 4, 'corpus_christi', s),
      ('GQ', 2027, 5, 27, 'corpus_christi', s),
      ('UY', 2026, 1, 6, 'epiphany', s),
    ];
    for (final (code, y, mo, dd, id, rank) in cases) {
      expectDay(rulesOf(code), y, mo, dd, id, rank);
    }
  });

  test('ni_keeps_immaculate_on_advent_sunday_others_move', () {
    // 8/12/2030 é domingo: NI fica nele; PY (sem a licença) passa para 9/12.
    final py = rulesOf('PY');
    expect(day(py, 2030, 12, 8).main.rank, Rank.sunday);
    expectDay(
      py,
      2030,
      12,
      9,
      'immaculate_conception_of_the_blessed_virgin_mary',
      Rank.solemnity,
    );
  });

  test(
    'national_proper_always_has_readings',
    () {
      final falhas = <String>[];
      for (final code in kSpanishCountries.followedBy(['ROMANO'])) {
        final f = File('assets/conteudo/calendarios/$code.json');
        final r = f.existsSync()
            ? rulesFromJson(f.readAsStringSync())
            : romanRules;
        for (
          var x = d(2026, 12, 1);
          !x.isAfter(d(2030, 12, 31));
          x = d(x.year, x.month, x.day + 1)
        ) {
          final l = dayOf(x, santoral, rules: r);
          final t = readingsFor(l, table);
          if (t == null || t.isEmpty) {
            falhas.add(
              '$code ${x.toIso8601String().substring(0, 10)} ${l.readingsKey}',
            );
          }
        }
      }
      expect(
        falhas.take(20),
        isEmpty,
        reason: '${falhas.length} dias sem leituras',
      );
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );
}
