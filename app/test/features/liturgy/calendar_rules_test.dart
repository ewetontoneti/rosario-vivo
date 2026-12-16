import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/liturgy/calendar.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );

  test('brazil_rules_identical_to_today', () {
    // O arquivo foi gerado com o código de antes da refatoração.
    final snapshot = File(
      'test/fixtures/brazil_calendar_2024_2032.txt',
    ).readAsLinesSync();
    var i = 0;
    for (
      var x = d(2024, 1, 1);
      x.year <= 2032;
      x = d(x.year, x.month, x.day + 1)
    ) {
      final a = dayOf(x, santoral);
      final b = dayOf(
        x,
        santoral,
        rules: brazilRules,
        labels: const PtLabels(),
      );
      for (final l in [a, b]) {
        final line = [
          x.toIso8601String().substring(0, 10),
          l.main.id,
          l.main.name,
          l.main.rank.name,
          l.main.color.name,
          l.readingsKey,
          l.fallbackKey ?? '',
          l.optional.map((c) => '${c.id}:${c.name}').join(','),
          l.time.season.name,
          l.time.week,
          l.time.sundayCycle,
        ].join('|');
        expect(line, snapshot[i], reason: 'dia $x');
      }
      i++;
    }
    expect(i, snapshot.length);
  });

  test('roman_epiphany_jan6', () {
    expect(epiphany(2027, EpiphanyRule.jan6), d(2027, 1, 6));
    expect(ascension(2027, false), d(2027, 5, 6));
    final ep = dayOf(d(2027, 1, 6), santoral, rules: romanRules);
    expect(ep.main.id, 'epiphany');
    final asc = dayOf(d(2027, 5, 6), santoral, rules: romanRules);
    expect(asc.main.id, 'ascension_of_the_lord');
    expect(
      dayOf(d(2027, 5, 9), santoral, rules: romanRules).main.id,
      isNot('ascension_of_the_lord'),
    );
  });

  test('roman_peter_paul_on_29_06', () {
    final l = dayOf(d(2027, 6, 29), santoral, rules: romanRules);
    expect(l.main.id, 'peter_and_paul_apostles');
    expect(
      dayOf(d(2027, 7, 4), santoral, rules: romanRules).main.id,
      isNot('peter_and_paul_apostles'),
    );
  });

  test('rulesForCode', () {
    expect(rulesForCode('BR'), same(brazilRules));
    expect(rulesForCode('MX'), same(romanRules));
    expect(rulesForCode('ROMANO'), same(romanRules));
  });
}
