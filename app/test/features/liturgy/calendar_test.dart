import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/liturgy/calendar.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  LiturgicalDay day(int y, int m, int dd) => dayOf(d(y, m, dd), santoral);

  test('brazil_2027', () {
    final pp = day(2027, 7, 4).main;
    expect(pp.id, 'peter_and_paul_apostles');
    expect(pp.rank, Rank.solemnity);
    expect(pp.color, LitColor.red);
    expect(day(2027, 6, 29).main.id, isNot('peter_and_paul_apostles'));
    expect(day(2027, 8, 15).main.id, 'assumption_of_the_blessed_virgin_mary');
    expect(day(2027, 11, 7).main.id, 'all_saints');
    expect(day(2027, 11, 1).main.id, isNot('all_saints'));
    expect(day(2027, 5, 27).main.id, 'corpus_christi');
    expect(day(2027, 5, 9).main.id, 'ascension_of_the_lord');
    final ap = day(2027, 10, 12).main;
    expect(ap.id, 'our_lady_of_aparecida');
    expect(ap.rank, Rank.solemnity);
    expect(ap.color, LitColor.white);
    expect(day(2027, 6, 9).main.id, 'joseph_de_anchieta_priest');
    expect(day(2027, 6, 9).main.rank, Rank.memorial);
    expect(day(2027, 8, 13).main.id, 'dulce_lopes_pontes_virgin');
  });

  test('brazil_sunday_transfers_other_years', () {
    // 2026: 29/6 é segunda → domingo 28/6 (CNBB e gcatholic.org);
    // 15/8 é sábado → 16/8; 1/11 é domingo → fica.
    expect(day(2026, 6, 28).main.id, 'peter_and_paul_apostles');
    expect(day(2026, 7, 5).main.id, isNot('peter_and_paul_apostles'));
    expect(day(2026, 8, 16).main.id, 'assumption_of_the_blessed_virgin_mary');
    expect(day(2026, 11, 1).main.id, 'all_saints');
    // 2025: 29/6 é domingo → fica.
    expect(day(2025, 6, 29).main.id, 'peter_and_paul_apostles');
    // 29/6 no sábado → domingo 30/6 (liturgia diária da CNBB, 2024).
    expect(day(2024, 6, 30).main.id, 'peter_and_paul_apostles');
    expect(day(2024, 7, 7).main.id, isNot('peter_and_paul_apostles'));
    expect(day(2030, 6, 30).main.id, 'peter_and_paul_apostles');
  });

  test('transfers_when_impeded', () {
    expect(day(2027, 3, 25).main.id, isNot('annunciation_of_the_lord'));
    expect(day(2027, 4, 5).main.id, 'annunciation_of_the_lord');
    expect(day(2028, 3, 19).main.id, isNot('joseph_spouse_of_mary'));
    expect(day(2028, 3, 20).main.id, 'joseph_spouse_of_mary');
    // Brasil: a Imaculada Conceição fica no domingo do Advento (liturgia
    // diária da CNBB 2024; gcatholic.org, Brasil 2024 e 2030).
    for (final y in [2024, 2030]) {
      expect(
        day(y, 12, 8).main.id,
        'immaculate_conception_of_the_blessed_virgin_mary',
      );
      expect(day(y, 12, 9).main.id, isNot(startsWith('immaculate')));
    }
    expect(day(2030, 12, 8).readingsKey, '1208');
    // São José na Semana Santa (2035: Ramos 18/3) → sábado anterior, 17/3.
    expect(day(2035, 3, 17).main.id, 'joseph_spouse_of_mary');
  });

  test('weekdays_that_depend_on_the_sunday_cycle', () {
    // Segunda da 1ª semana do Advento (Is 4,2-6 no ano A) e da 5ª semana da
    // Quaresma (Jo 8,12-20 no ano C): a chave leva o ciclo.
    expect(day(2025, 12, 1).readingsKey, 'advent.week1.2.a');
    expect(day(2024, 12, 2).readingsKey, 'advent.week1.2.c');
    expect(day(2025, 4, 7).readingsKey, 'lent.week5.2.c');
    expect(day(2024, 3, 18).readingsKey, 'lent.week5.2.b');
    expect(day(2025, 12, 2).readingsKey, 'advent.week1.3');
  });

  test('movable_marian_memorials_prevail', () {
    // Memória móvel vence a memória fixa do mesmo dia (gcatholic.org,
    // Brasil 2025 e 2030; liturgia diária da CNBB 2025).
    expect(day(2025, 6, 9).main.id, 'mary_mother_of_the_church');
    expect(day(2025, 6, 9).readingsKey, 'maryMotherOfTheChurch');
    expect(day(2025, 6, 28).main.id, 'immaculate_heart_of_mary');
    expect(day(2025, 6, 28).readingsKey, 'immaculateHeartOfMary');
    expect(day(2030, 6, 10).main.id, 'mary_mother_of_the_church');
    expect(day(2030, 6, 29).main.id, 'immaculate_heart_of_mary');
  });

  test('lent_memorial_is_commemoration', () {
    final x = day(2027, 3, 17);
    expect(x.main.rank, Rank.weekday);
    expect(x.main.color, LitColor.purple);
    expect(x.optional.map((c) => c.id), contains('patrick_of_ireland_bishop'));
  });

  test('ordinary_weekday_with_optional_memorial', () {
    // 2027-07-15 (quinta): São Boaventura é memória → main.
    expect(day(2027, 7, 15).main.rank, Rank.memorial);
    // 2027-07-13 (terça): Santo Henrique é facultativa → dia de semana.
    final x = day(2027, 7, 13);
    expect(x.main.rank, Rank.weekday);
    expect(x.main.color, LitColor.green);
    expect(x.optional, isNotEmpty);
  });

  test('lord_feast_on_sunday', () {
    final x = day(2028, 8, 6).main;
    expect(x.id, 'transfiguration_of_the_lord');
    expect(x.color, LitColor.white);
    // Festa de santo no domingo do Tempo Comum perde para o domingo:
    // São Tiago em 2027-07-25 é domingo.
    expect(day(2027, 7, 25).main.rank, Rank.sunday);
  });

  test('rose_sundays', () {
    expect(day(2026, 12, 13).main.color, LitColor.rose);
    expect(day(2027, 3, 7).main.color, LitColor.rose);
  });

  test('proper_of_time_names_and_colors', () {
    expect(day(2027, 3, 28).main.name, 'Domingo da Páscoa');
    expect(day(2027, 2, 10).main.name, 'Quarta-feira de Cinzas');
    expect(day(2027, 3, 26).main.color, LitColor.red);
    expect(day(2027, 5, 16).main.color, LitColor.red);
    expect(day(2027, 7, 18).main.name, '16º Domingo do Tempo Comum');
    expect(
      day(2027, 7, 13).main.name,
      'Terça-feira da 15ª Semana do Tempo Comum',
    );
    expect(day(2026, 12, 25).main.name, 'Natal do Senhor');
    expect(day(2027, 1, 1).main.id, 'mary_mother_of_god');
    expect(day(2026, 12, 27).main.id, 'holy_family');
    expect(day(2027, 11, 21).main.id, 'christ_the_king');
  });

  test('readings_keys', () {
    expect(day(2027, 7, 13).readingsKey, 'ordinary.week15.3.odd');
    expect(day(2028, 7, 11).fallbackKey, 'ordinary.week14.3.even');
    expect(day(2027, 7, 18).readingsKey, 'ordinary.week16.1.b');
    expect(day(2027, 3, 21).readingsKey, 'lent.week6.1.b');
    expect(day(2027, 3, 25).readingsKey, 'easter.week0.5.day');
    expect(day(2027, 3, 26).readingsKey, 'easter.week0.6');
    expect(day(2027, 3, 28).readingsKey, 'easter.week1.1.b');
    expect(day(2027, 5, 16).readingsKey, 'easter.week8.1.b');
    expect(day(2027, 10, 12).readingsKey, '1012');
    expect(day(2027, 7, 4).readingsKey, '0629');
    expect(day(2027, 8, 15).readingsKey, 'assumption.day');
    expect(day(2027, 4, 5).readingsKey, 'annunciation');
    expect(day(2026, 12, 18).readingsKey, '1218');
    expect(day(2026, 12, 25).readingsKey, '1225.day');
    // Epifania 3/1/2027: sábado 2/1 é antes dela; segunda 4/1, depois.
    expect(day(2027, 1, 2).readingsKey, '0102');
    expect(day(2027, 1, 3).readingsKey, 'epiphany');
    expect(day(2027, 1, 4).readingsKey, 'christmas.week2.2');
    expect(day(2027, 1, 10).readingsKey, 'baptism.b');
    expect(day(2026, 12, 27).readingsKey, 'holyFamily.b');
    expect(day(2027, 1, 1).readingsKey, '0101');
    expect(day(2027, 2, 10).readingsKey, 'lent.week0.4');
    // Memória sem leituras próprias na tabela cai no dia de semana.
    expect(day(2027, 7, 15).fallbackKey, 'ordinary.week15.5.odd');
  });

  test('romcal_brazil_cases', () {
    expect(
      day(2026, 6, 8).optional.map((c) => c.id),
      contains('ephrem_the_syrian_deacon'),
    );
    expect(day(2023, 6, 9).main.id, 'joseph_de_anchieta_priest');
    expect(
      day(2024, 7, 9).main.id,
      'paulina_of_the_agonizing_heart_of_jesus_visintainer_virgin',
    );
    expect(day(2024, 7, 16).main.id, 'our_lady_of_mount_carmel');
    expect(day(2024, 7, 16).main.rank, Rank.feast);
    expect(day(2024, 8, 23).main.rank, Rank.feast);
    expect(day(2024, 10, 3).main.rank, Rank.memorial);
  });

  test('every_solemnity_is_celebrated', () {
    final solemnities = santoral.entries
        .where((e) => e.grade == 'solenidade')
        .map((e) => e.id)
        .toSet();
    for (var y = 2026; y <= 2050; y++) {
      final seen = <String>{};
      var x = d(y, 1, 1);
      while (x.year == y) {
        seen.add(dayOf(x, santoral).main.id);
        x = DateTime.utc(x.year, x.month, x.day + 1);
      }
      expect(seen, containsAll(solemnities), reason: '$y');
    }
    // 2031: Finados no domingo 2/11 → Todos os Santos no sábado 1/11.
    expect(day(2031, 11, 1).main.id, 'all_saints');
    expect(
      day(2031, 11, 2).main.id,
      'commemoration_of_all_the_faithful_departed',
    );
    // 2033: Sagrado Coração em 24/6 → São João Batista na véspera.
    expect(day(2033, 6, 24).main.id, 'sacred_heart_of_jesus');
    expect(day(2033, 6, 23).main.id, 'nativity_of_john_the_baptist');
  });

  test('sweep_2026_2050', () {
    var x = d(2026, 1, 1);
    while (!x.isAfter(d(2050, 12, 31))) {
      final l = dayOf(x, santoral);
      expect(l.main.name, isNotEmpty, reason: '$x');
      expect(l.readingsKey, isNotEmpty, reason: '$x');
      x = DateTime.utc(x.year, x.month, x.day + 1);
    }
  });
}
