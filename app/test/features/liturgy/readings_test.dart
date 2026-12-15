import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/liturgy/calendar.dart';
import 'package:rosario_vivo/features/liturgy/readings.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

/// Dias sem leituras na tabela (a tela mostraria só o botão da CNBB).
const _semLeituras = <String>{};

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final source = File('assets/conteudo/leituras.json').readAsStringSync();
  final table = parseReadings(source);
  List<Reading>? on(int y, int m, int dd) =>
      readingsFor(dayOf(d(y, m, dd), santoral), table);

  test('no_text_in_table', () {
    final raw = jsonDecode(source) as Map<String, dynamic>;
    for (final e in raw.entries) {
      for (final l in (e.value['leituras'] as List)) {
        final ref = l['ref'] as String;
        expect(ref.length, lessThanOrEqualTo(80), reason: e.key);
        expect(ref.contains('\n'), isFalse, reason: e.key);
      }
    }
  });

  test('coverage_2026_2050', () {
    final faltam = <String>{};
    var x = d(2026, 1, 1);
    while (!x.isAfter(d(2050, 12, 31))) {
      final day = dayOf(x, santoral);
      final r = readingsFor(day, table);
      if (r == null || !r.any((l) => l.kind == ReadingKind.gospel)) {
        faltam.add(day.readingsKey);
      }
      x = DateTime.utc(x.year, x.month, x.day + 1);
    }
    expect(faltam, _semLeituras);
  });

  test('known_refs', () {
    String gospel(List<Reading>? r) =>
        r!.firstWhere((l) => l.kind == ReadingKind.gospel).ref;
    expect(gospel(on(2027, 10, 12)), 'Jo 2,1-11');
    expect(gospel(on(2027, 11, 7)), 'Mt 5,1-12a');
    final ramos = on(2027, 3, 21)!;
    final g = ramos.firstWhere((l) => l.kind == ReadingKind.gospel);
    expect(g.ref, 'Mc 14,1-15,47');
    expect(g.shortRef, 'Mc 15,1-39');
    expect(on(2027, 7, 4)!.first.ref, 'At 12,1-11');
    expect(on(2027, 7, 4)!.map((l) => l.kind), [
      ReadingKind.first,
      ReadingKind.psalm,
      ReadingKind.second,
      ReadingKind.gospel,
    ]);
  });

  test('weekdays_that_depend_on_the_sunday_cycle', () {
    String gospel(List<Reading>? r) =>
        r!.firstWhere((l) => l.kind == ReadingKind.gospel).ref;
    String first(List<Reading>? r) => r!.first.ref;
    // Conferidos na liturgia diária da CNBB e no Vatican News.
    expect(first(on(2025, 12, 1)), 'Is 4,2-6'); // ano A
    expect(first(on(2024, 12, 2)), 'Is 2,1-5'); // ano C
    expect(gospel(on(2025, 4, 7)), 'Jo 8,12-20'); // ano C
    expect(gospel(on(2026, 3, 23)), 'Jo 8,1-11'); // ano A
    expect(gospel(on(2026, 4, 27)), 'Jo 10,11-18'); // ano A
    expect(gospel(on(2025, 5, 12)), 'Jo 10,1-10'); // ano C
    expect(gospel(on(2026, 8, 3)), 'Mt 14,22-36'); // ano A
    expect(gospel(on(2026, 8, 4)), 'Mt 15,1-2.10-14'); // ano A
    expect(gospel(on(2025, 8, 5)), 'Mt 14,22-36'); // ano C
    // Memória sem leituras próprias num desses dias: volta ao dia de semana.
    expect(gospel(on(2025, 8, 4)), 'Mt 14,13-21');
  });

  test('fixes_from_the_brazilian_check', () {
    String gospel(List<Reading>? r) =>
        r!.firstWhere((l) => l.kind == ReadingKind.gospel).ref;
    expect(on(2025, 6, 8)!.first.ref, 'At 2,1-11'); // Pentecostes C
    expect(gospel(on(2025, 6, 9)), 'Jo 19,25-34'); // Mãe da Igreja
    expect(on(2024, 12, 8)!.first.ref, 'Gn 3,9-15.20'); // Imaculada
    expect(on(2026, 6, 28)!.first.ref, 'At 12,1-11'); // Pedro e Paulo
    expect(on(2026, 7, 24)!.first.ref, 'Jr 3,14-17');
    expect(on(2027, 7, 16)!.first.ref, 'Zc 2,14-17'); // N. Sra. do Carmo
    expect(on(2027, 7, 26)!.first.ref, 'Eclo 44,1.10-15');
  });

  test('cleanup', () {
    final t = parseReadings(
      '{"x":{"titulo":"t","leituras":[{"tipo":"1a","ref":"Hb 1,1-6"}]}}',
    );
    expect(t['x']!.single.ref, 'Hb 1,1-6');
    // Sem tabela, nada (a tela mostra só o botão da CNBB).
    expect(readingsFor(dayOf(d(2027, 7, 13), santoral), const {}), isNull);
  });
}
