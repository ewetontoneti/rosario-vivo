import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/calendar.dart';
import 'package:rosario_vivo/features/liturgy/labels_en.dart';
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
  // Em polonês o PL soma as leituras próprias (só referências).
  final plTable = {
    ...table,
    ...parseReadings(
      File('assets/conteudo/leituras_propias.pl.json').readAsStringSync(),
    ),
  };
  // Em alemão o DE, AT e LI somam as leituras próprias (só referências).
  final deTable = {
    ...table,
    ...parseReadings(
      File('assets/conteudo/leituras_propias.de.json').readAsStringSync(),
    ),
  };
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
      for (final code in {
        ...kSpanishCountries,
        ...kEnglishCountries,
        ...kPortugueseCountries,
      }) {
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

  test('english_countries_known_days', () {
    const s = Rank.solemnity, f = Rank.feast, m = Rank.memorial;
    // Datas das fontes em docs/pesquisa/calendarios-en/<PAIS>.md (gcatholic e
    // Universalis; a conferência quando o .md diz "read"). Dias 2026-2027.
    final cases = <(String, int, int, int, String, Rank)>[
      // Filipinas
      ('PH', 2026, 9, 28, 'lawrence_ruiz_and_companions_martyrs', f),
      ('PH', 2027, 9, 28, 'lawrence_ruiz_and_companions_martyrs', f),
      ('PH', 2026, 10, 21, 'pedro_calungsod_martyr', f),
      ('PH', 2027, 10, 21, 'pedro_calungsod_martyr', f),
      ('PH', 2026, 1, 9, 'jesus_nazareno', f),
      ('PH', 2027, 1, 17, 'santo_nino', f),
      ('PH', 2027, 1, 3, 'epiphany', s),
      ('PH', 2027, 5, 9, 'ascension_of_the_lord', s),
      ('PH', 2027, 5, 30, 'corpus_christi', s),
      // Estados Unidos (nomes e 2 memórias em inglês)
      ('US', 2026, 12, 12, 'our_lady_of_guadalupe', f),
      ('US', 2026, 1, 5, 'john_neumann', m),
      ('US', 2026, 7, 14, 'kateri_tekakwitha', m),
      ('US', 2027, 5, 9, 'ascension_of_the_lord', s),
      ('US', 2026, 11, 13, 'frances_xavier_cabrini', m),
      ('US', 2027, 11, 13, 'frances_xavier_cabrini', m),
      ('US', 2026, 1, 4, 'epiphany', s),
      // Inglaterra e País de Gales
      ('GB', 2026, 4, 23, 'george_of_lydda_martyr', s),
      ('GB', 2027, 4, 23, 'george_of_lydda_martyr', s),
      ('GB', 2027, 1, 6, 'epiphany', s),
      ('GB', 2027, 5, 6, 'ascension_of_the_lord', s),
      ('GB', 2027, 5, 30, 'corpus_christi', s),
      ('GB', 2026, 3, 17, 'patrick_of_ireland_bishop', f),
      ('GB', 2026, 9, 24, 'our_lady_of_walsingham', f),
      ('GB', 2027, 6, 22, 'john_fisher_bishop_and_thomas_more_martyrs', f),
      // Irlanda
      ('IE', 2026, 3, 17, 'patrick_of_ireland_bishop', s),
      ('IE', 2027, 3, 17, 'patrick_of_ireland_bishop', s),
      ('IE', 2027, 2, 1, 'brigid_of_kildare_abbess', f),
      ('IE', 2026, 8, 17, 'our_lady_of_knock', m),
      ('IE', 2026, 6, 9, 'columba_of_iona_abbot', f),
      ('IE', 2026, 11, 6, 'all_saints_of_ireland', f),
      ('IE', 2027, 5, 9, 'ascension_of_the_lord', s),
      // Austrália
      ('AU', 2026, 8, 8, 'mary_of_the_cross_mackillop_religious', s),
      ('AU', 2027, 8, 8, 'mary_of_the_cross_mackillop_religious', s),
      ('AU', 2026, 3, 17, 'patrick_of_ireland_bishop', s),
      ('AU', 2027, 5, 24, 'our_lady_help_of_christians', s),
      ('AU', 2026, 4, 28, 'peter_chanel_priest', m),
      ('AU', 2026, 5, 17, 'ascension_of_the_lord', s),
      // Canadá
      ('CA', 2026, 12, 12, 'our_lady_of_guadalupe', f),
      (
        'CA',
        2026,
        9,
        26,
        'john_de_brebeuf_isaac_jogues_priests_and_companions_martyrs',
        f,
      ),
      ('CA', 2027, 7, 26, 'joachim_and_anne_parents_of_mary', f),
      ('CA', 2026, 10, 16, 'marguerite_dyouville_religious', m),
      ('CA', 2026, 1, 7, 'andre_bessette', m),
      ('CA', 2027, 4, 17, 'kateri_tekakwitha', m),
      // Nigéria
      ('NG', 2026, 1, 20, 'cyprian_michael_iwene_tansi_priest', f),
      ('NG', 2026, 3, 17, 'patrick_of_ireland_bishop', f),
      ('NG', 2026, 4, 30, 'our_lady_mother_of_africa', f),
      ('NG', 2026, 10, 1, 'our_lady_queen_of_nigeria', s),
      ('NG', 2027, 10, 1, 'our_lady_queen_of_nigeria', s),
      ('NG', 2026, 11, 6, 'all_saints_of_africa', m),
      ('NG', 2027, 5, 6, 'ascension_of_the_lord', s),
      // Índia
      ('IN', 2026, 7, 3, 'thomas_apostle', s),
      ('IN', 2026, 12, 3, 'francis_xavier_priest', f),
      ('IN', 2026, 7, 28, 'alphonsa_of_the_immaculate_conception_virgin', m),
      ('IN', 2026, 5, 17, 'ascension_of_the_lord', s),
      // Uganda
      ('UG', 2026, 6, 3, 'charles_lwanga_and_companions_martyrs', s),
      ('UG', 2026, 4, 30, 'our_lady_mother_of_africa', f),
      ('UG', 2026, 11, 6, 'all_saints_of_africa', m),
      // Tanzânia
      ('TZ', 2026, 4, 30, 'our_lady_mother_of_africa', f),
      ('TZ', 2026, 11, 6, 'all_saints_of_africa', m),
      ('TZ', 2027, 5, 9, 'ascension_of_the_lord', s),
      // Quênia
      ('KE', 2026, 4, 30, 'our_lady_mother_of_africa', f),
      ('KE', 2026, 11, 6, 'all_saints_of_africa', m),
      ('KE', 2027, 5, 30, 'corpus_christi', s),
      // Nova Zelândia
      ('NZ', 2027, 4, 28, 'peter_chanel_priest', f),
      ('NZ', 2026, 8, 8, 'mary_of_the_cross_mackillop_religious', f),
      ('NZ', 2027, 3, 17, 'patrick_of_ireland_bishop', f),
      ('NZ', 2027, 5, 9, 'ascension_of_the_lord', s),
      // Gana (Ascensão e Corpus Christi na quinta)
      ('GH', 2026, 4, 30, 'our_lady_mother_of_africa', f),
      ('GH', 2027, 5, 6, 'ascension_of_the_lord', s),
      ('GH', 2027, 5, 27, 'corpus_christi', s),
      // Zâmbia
      ('ZM', 2026, 4, 30, 'our_lady_mother_of_africa', f),
      ('ZM', 2026, 11, 6, 'all_saints_of_africa', m),
      ('ZM', 2027, 5, 9, 'ascension_of_the_lord', s),
      // Malawi
      ('MW', 2026, 4, 30, 'our_lady_mother_of_africa', f),
      ('MW', 2026, 11, 6, 'all_saints_of_africa', m),
      ('MW', 2027, 5, 30, 'corpus_christi', s),
      // África do Sul
      ('ZA', 2026, 4, 30, 'our_lady_mother_of_africa', f),
      ('ZA', 2027, 2, 1, 'benedict_daswa_martyr', m),
      ('ZA', 2026, 10, 10, 'daniel_comboni_bishop', m),
      ('ZA', 2027, 5, 30, 'corpus_christi', s),
      ('ZA', 2026, 8, 16, 'assumption_of_the_blessed_virgin_mary', s),
    ];
    for (final (code, y, mo, dd, id, rank) in cases) {
      expectDay(rulesOf(code), y, mo, dd, id, rank);
    }
  });

  test('french_countries_known_days', () {
    const s = Rank.solemnity, f = Rank.feast, m = Rank.memorial;
    // Datas das fontes em docs/pesquisa/fr/calendarios/<PAIS>.md (gcatholic e
    // AELF). Cada caso: a celebração é a principal do dia.
    final cases = <(String, int, int, int, String, Rank)>[
      // França
      ('FR', 2026, 5, 30, 'joan_of_arc_virgin', m),
      ('FR', 2027, 1, 3, 'epiphany', s),
      ('FR', 2027, 5, 6, 'ascension_of_the_lord', s),
      ('FR', 2027, 5, 30, 'corpus_christi', s),
      // Bélgica
      ('BE', 2026, 2, 6, 'amand_of_maastricht_bishop', m),
      ('BE', 2028, 5, 10, 'damien_de_veuster_priest', m),
      ('BE', 2026, 11, 3, 'hubert_of_liege_bishop', m),
      ('BE', 2027, 5, 30, 'corpus_christi', s),
      // Suíça
      ('CH', 2026, 9, 25, 'nicholas_of_flue_hermit', s),
      ('CH', 2027, 1, 6, 'epiphany', s),
      ('CH', 2027, 5, 27, 'corpus_christi', s),
      ('CH', 2027, 5, 6, 'ascension_of_the_lord', s),
      // Luxemburgo
      ('LU', 2026, 5, 2, 'mary_consoler_of_the_afflicted', s),
      ('LU', 2026, 7, 13, 'henry_ii_emperor', m),
      ('LU', 2028, 11, 7, 'willibrord_of_utrecht_bishop', f),
      ('LU', 2027, 1, 6, 'epiphany', s),
      ('LU', 2027, 5, 30, 'corpus_christi', s),
      // Canadá (o mesmo CA.json do inglês)
      ('CA', 2026, 1, 7, 'andre_bessette', m),
      ('CA', 2027, 4, 17, 'kateri_tekakwitha', m),
      ('CA', 2026, 5, 6, 'francois_de_laval_bishop', m),
      ('CA', 2027, 7, 26, 'joachim_and_anne_parents_of_mary', f),
      ('CA', 2027, 1, 3, 'epiphany', s),
      ('CA', 2027, 5, 9, 'ascension_of_the_lord', s),
      // Haiti
      ('HT', 2027, 5, 6, 'ascension_of_the_lord', s),
      ('HT', 2027, 5, 27, 'corpus_christi', s),
    ];
    for (final (code, y, mo, dd, id, rank) in cases) {
      expectDay(rulesOf(code), y, mo, dd, id, rank);
    }
    // Facultativas: aparecem entre as opcionais do dia.
    for (final (code, y, mo, dd, id) in [
      ('FR', 2026, 1, 3, 'genevieve_virgin'),
      ('FR', 2028, 2, 18, 'bernadette_soubirous_virgin'),
      ('FR', 2026, 9, 19, 'our_lady_of_la_salette'),
      ('BE', 2026, 6, 10, 'edward_poppe_priest'),
      ('CH', 2026, 9, 22, 'maurice_and_companions_martyrs'),
      ('CH', 2026, 4, 27, 'peter_canisius_priest'),
      ('LU', 2026, 1, 3, 'irmina_of_trier_abbess'),
      ('LU', 2026, 9, 18, 'lambert_of_maastricht_bishop'),
      ('CA', 2026, 1, 8, 'raymond_of_penyafort_priest'),
      ('CA', 2026, 5, 4, 'marie_leonie_paradis_religious'),
      ('CA', 2026, 8, 5, 'frederic_janssoone_priest'),
    ]) {
      final l = day(rulesOf(code), y, mo, dd);
      expect(
        [l.main.id, ...l.optional.map((c) => c.id)],
        contains(id),
        reason: '$code $y-$mo-$dd',
      );
    }
  });

  test('italian_countries_known_days', () {
    const s = Rank.solemnity, f = Rank.feast, m = Rank.memorial;
    // A Suíça em italiano soma o próprio de Lugano (CH.it.names.json).
    final chIt =
        jsonDecode(
              File(
                'assets/conteudo/calendarios/CH.it.names.json',
              ).readAsStringSync(),
            )
            as Map<String, dynamic>;
    final chItRules = rulesFromJson(
      File('assets/conteudo/calendarios/CH.json').readAsStringSync(),
      extraProper: chIt['propio'] as List,
      variant: 'it',
    );
    // Datas das fontes em docs/pesquisa/it/calendarios/<PAIS>.md (gcatholic,
    // CEI). Cada caso: a celebração é a principal do dia.
    final cases = <(CalendarRules, int, int, int, String, Rank)>[
      // Itália
      (rulesOf('IT'), 2027, 10, 4, 'francis_of_assisi', f),
      (rulesOf('IT'), 2027, 4, 29, 'catherine_of_siena_virgin', f),
      (rulesOf('IT'), 2026, 7, 23, 'bridget_of_sweden_religious', f),
      (rulesOf('IT'), 2027, 1, 6, 'epiphany', s),
      (rulesOf('IT'), 2027, 5, 9, 'ascension_of_the_lord', s),
      (rulesOf('IT'), 2027, 5, 30, 'corpus_christi', s),
      // San Marino
      (rulesOf('SM'), 2026, 9, 3, 'marinus_of_rimini_deacon', f),
      (rulesOf('SM'), 2026, 8, 1, 'leo_of_montefeltro_priest', f),
      (rulesOf('SM'), 2027, 7, 20, 'bridget_of_sweden_religious', f),
      (rulesOf('SM'), 2027, 12, 10, 'our_lady_of_loreto', f),
      (rulesOf('SM'), 2026, 6, 4, 'quirinus_of_siscia_bishop_and_martyr', m),
      // Vaticano
      (rulesOf('VA'), 2027, 6, 29, 'peter_and_paul_apostles', s),
      (rulesOf('VA'), 2027, 6, 30, 'first_martyrs_of_the_holy_roman_church', m),
      (rulesOf('VA'), 2027, 1, 22, 'vincent_pallotti_priest', m),
      (rulesOf('VA'), 2027, 7, 7, 'holy_bishops_of_the_roman_church', m),
      // Suíça em italiano
      (chItRules, 2026, 9, 25, 'nicholas_of_flue_hermit', s),
      (chItRules, 2026, 9, 1, 'our_lady_of_sasso', f),
      (chItRules, 2026, 10, 14, 'dedication_of_the_cathedral_lugano', f),
      (chItRules, 2026, 11, 4, 'charles_borromeo_bishop', f),
      (chItRules, 2027, 5, 6, 'ascension_of_the_lord', s),
      (chItRules, 2027, 5, 27, 'corpus_christi', s),
    ];
    for (final (r, y, mo, dd, id, rank) in cases) {
      expectDay(r, y, mo, dd, id, rank);
    }
    // O francês da Suíça não ganha o próprio de Lugano.
    expectDay(rulesOf('CH'), 2026, 11, 4, 'charles_borromeo_bishop', m);
    // San Marino não celebra Santo Afonso (1/8) nem São Gregório (3/9).
    for (final (y, mo, dd, id) in [
      (2026, 8, 1, 'alphonsus_mary_liguori_bishop'),
      (2026, 9, 3, 'gregory_i_the_great_pope'),
    ]) {
      final l = day(rulesOf('SM'), y, mo, dd);
      expect([l.main.id, ...l.optional.map((c) => c.id)], isNot(contains(id)));
    }
  });

  test('polish_calendar_known_days', () {
    const s = Rank.solemnity, f = Rank.feast;
    final pl = rulesOf('PL');
    // Datas de docs/pesquisa/calendarios-pl/pl.md (gcatholic, Ordo de Poznań).
    final cases = <(int, int, int, String, Rank)>[
      (2027, 4, 23, 'adalbert_of_prague_bishop', s),
      (2027, 5, 3, 'our_lady_queen_of_poland', s),
      (2027, 5, 8, 'stanislaus_of_szczepanow_bishop_martyr', s),
      (2027, 8, 26, 'our_lady_of_czestochowa', s),
      (2027, 9, 18, 'stanislaus_kostka', f),
      (2027, 3, 4, 'casimir_of_poland', f),
      (2028, 5, 16, 'andrew_bobola_priest_martyr', f),
      (2027, 1, 6, 'epiphany', s),
      (2027, 5, 9, 'ascension_of_the_lord', s),
      (2027, 5, 27, 'corpus_christi', s),
      // 3/5/2026 é domingo da Páscoa: a Rainha da Polônia passa para 4/5.
      (2026, 5, 4, 'our_lady_queen_of_poland', s),
      // Filip e Jakub na festa de 6/5 (3/5 é a solenidade da Rainha).
      (2027, 5, 6, 'philip_and_james_apostles', f),
    ];
    for (final (y, mo, dd, id, rank) in cases) {
      expectDay(pl, y, mo, dd, id, rank);
    }
    final l = day(pl, 2026, 5, 3);
    expect(l.main.id, isNot('our_lady_queen_of_poland'));
    // Aparecida não existe no calendário polonês.
    for (final y in [2026, 2027, 2028, 2030]) {
      final a = day(pl, y, 10, 12);
      expect(
        [
          a.main.id,
          ...a.optional.map((c) => c.id),
        ].where((i) => i.contains('aparecida')),
        isEmpty,
      );
    }
  });

  test('german_calendars_known_days', () {
    const s = Rank.solemnity, f = Rank.feast, m = Rank.memorial;
    final de = rulesOf('DE'), at = rulesOf('AT'), li = rulesOf('LI');
    final ch = rulesOf('CH'), lu = rulesOf('LU');
    // Datas e graus de docs/pesquisa/de/calendarios/*.md (GCatholic e os
    // Direktorien de Köln, Wien e Vaduz).
    final cases = <(CalendarRules, int, int, int, String, Rank)>[
      // Alemanha
      (de, 2027, 2, 24, 'matthias_apostle', f),
      (de, 2027, 6, 5, 'boniface_of_mainz_bishop', f),
      (de, 2026, 7, 2, 'visitation_of_mary', f),
      (de, 2027, 11, 19, 'elizabeth_of_hungary_religious', m),
      (
        de,
        2026,
        2,
        14,
        'cyril_constantine_the_philosopher_monk_and_methodius_michael_of_thessaloniki_bishop',
        f,
      ),
      (de, 2027, 1, 6, 'epiphany', s),
      (de, 2027, 5, 6, 'ascension_of_the_lord', s),
      (de, 2027, 5, 27, 'corpus_christi', s),
      // Áustria: Bonifácio segue memória
      (at, 2026, 6, 5, 'boniface_of_mainz_bishop', m),
      (at, 2026, 2, 24, 'matthias_apostle', f),
      (at, 2026, 4, 29, 'catherine_of_siena_virgin', f),
      (at, 2026, 5, 14, 'ascension_of_the_lord', s),
      (at, 2026, 6, 4, 'corpus_christi', s),
      (at, 2027, 1, 6, 'epiphany', s),
      // Liechtenstein
      (li, 2026, 12, 2, 'lucius_of_chur_bishop_martyr', s),
      (li, 2026, 9, 25, 'nicholas_of_flue_hermit', s),
      (li, 2026, 10, 5, 'dedication_of_the_cathedral_vaduz', f),
      (li, 2026, 7, 11, 'benedict_of_nursia_abbot', f),
      (li, 2027, 5, 6, 'ascension_of_the_lord', s),
      (li, 2027, 5, 27, 'corpus_christi', s),
      (li, 2027, 1, 6, 'epiphany', s),
      // Suíça e Luxemburgo
      (ch, 2027, 9, 25, 'nicholas_of_flue_hermit', s),
      (ch, 2027, 1, 6, 'epiphany', s),
      (ch, 2027, 5, 6, 'ascension_of_the_lord', s),
      (ch, 2027, 5, 27, 'corpus_christi', s),
      (lu, 2026, 11, 7, 'willibrord_of_utrecht_bishop', f),
      (lu, 2027, 1, 6, 'epiphany', s),
      (lu, 2027, 5, 6, 'ascension_of_the_lord', s),
      // Luxemburgo: Corpus Christi no domingo
      (lu, 2027, 5, 30, 'corpus_christi', s),
    ];
    for (final (r, y, mo, dd, id, rank) in cases) {
      expectDay(r, y, mo, dd, id, rank);
    }
    // Quinta-feira, 27/5/2027, em Luxemburgo não é Corpus Christi.
    expect(day(lu, 2027, 5, 27).main.id, isNot('corpus_christi'));
    // Gertrudes sai do calendário de Liechtenstein (17/11 é do Florin).
    for (final y in [2026, 2027, 2028]) {
      final l = day(li, y, 11, 17);
      expect([
        l.main.id,
        ...l.optional.map((c) => c.id),
      ], isNot(contains('gertrude_the_great_virgin')));
    }
    expect([
      day(de, 2026, 11, 17).main.id,
      ...day(de, 2026, 11, 17).optional.map((c) => c.id),
    ], contains('gertrude_the_great_virgin'));
    // Edith Stein (9/8) é festa (padroeira da Europa), com leituras do Schott;
    // em 2026 o 9/8 cai num domingo e a festa não aparece.
    for (final r in [de, at, li]) {
      final d = day(r, 2027, 8, 9);
      expect(d.main.id, 'teresa_benedicta_of_the_cross_stein_virgin');
      expect(d.main.rank, Rank.feast);
      expect(
        d.readingsKey,
        '${r.code}.teresa_benedicta_of_the_cross_stein_virgin',
      );
      expect(
        day(r, 2026, 8, 9).main.id,
        isNot('teresa_benedicta_of_the_cross_stein_virgin'),
      );
    }
    // Aparecida não existe nos calendários de língua alemã.
    for (final r in [de, at, li, ch, lu]) {
      for (final y in [2026, 2027, 2028, 2030]) {
        final a = day(r, y, 10, 12);
        expect(
          [
            a.main.id,
            ...a.optional.map((c) => c.id),
          ].where((i) => i.contains('aparecida')),
          isEmpty,
          reason: '${r.code} $y',
        );
      }
    }
  });

  test('us_in_english_adds_the_two_missing_memorials', () {
    final extra =
        jsonDecode(
              File(
                'assets/conteudo/calendarios/US.en.missing_propio.json',
              ).readAsStringSync(),
            )
            as List;
    final en = rulesFromJson(
      File('assets/conteudo/calendarios/US.json').readAsStringSync(),
      extraProper: extra,
    );
    for (final (y, mo, dd, id) in [
      (2027, 5, 10, 'damien_de_veuster_priest'),
      (2027, 7, 5, 'elizabeth_of_portugal'),
    ]) {
      expect(
        // Textos em inglês: o cache do ano é por país e por textos.
        dayOf(
          d(y, mo, dd),
          santoral,
          rules: en,
          labels: const EnLabels(),
        ).optional.map((c) => c.id),
        contains(id),
        reason: id,
      );
      expect(
        day(us, y, mo, dd).optional.map((c) => c.id),
        isNot(contains(id)),
        reason: '$id não entra no espanhol',
      );
    }
  });

  test(
    'national_proper_always_has_readings',
    () {
      final falhas = <String>[];
      for (final code in {
        ...kSpanishCountries,
        ...kEnglishCountries,
        ...kPortugueseCountries,
        ...kFrenchCountries,
        ...kItalianCountries,
        ...kPolishCountries,
        ...kGermanCountries,
      }.followedBy(['ROMANO', 'CH.it'])) {
        // 'CH.it': a Suíça com o app em italiano (soma o próprio de Lugano).
        final italianSwiss = code == 'CH.it';
        final f = File(
          'assets/conteudo/calendarios/${italianSwiss ? 'CH' : code}.json',
        );
        // Em inglês os EUA somam as 2 memórias que o calendário em espanhol
        // não tem (Damien 10/5 e Elizabeth de Portugal 5/7).
        final extra = code == 'US'
            ? jsonDecode(
                    File(
                      'assets/conteudo/calendarios/US.en.missing_propio.json',
                    ).readAsStringSync(),
                  )
                  as List
            : italianSwiss
            ? (jsonDecode(
                        File(
                          'assets/conteudo/calendarios/CH.it.names.json',
                        ).readAsStringSync(),
                      )
                      as Map<String, dynamic>)['propio']
                  as List
            : const [];
        final r = f.existsSync()
            ? rulesFromJson(
                f.readAsStringSync(),
                extraProper: extra,
                variant: italianSwiss ? 'it' : null,
              )
            : romanRules;
        for (
          var x = d(2026, 12, 1);
          !x.isAfter(d(2030, 12, 31));
          x = d(x.year, x.month, x.day + 1)
        ) {
          final l = dayOf(x, santoral, rules: r);
          final t = readingsFor(
            l,
            code == 'PL'
                ? plTable
                : kGermanCountries.contains(code)
                ? deTable
                : table,
          );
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
