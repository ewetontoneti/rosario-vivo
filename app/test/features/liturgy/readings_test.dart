import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/liturgy/calendar.dart';
import 'package:rosario_vivo/features/liturgy/readings.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

/// Festa brasileira sem leituras na tabela: a tela mostra só o botão da
/// CNBB (Nossa Senhora do Carmo usa o Comum de Nossa Senhora).
const _semLeituras = {'0716'};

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

  test('cleanup', () {
    final t = parseReadings(
      '{"x":{"titulo":"t","leituras":[{"tipo":"1a","ref":"Hb 1,1-6"}]}}',
    );
    expect(t['x']!.single.ref, 'Hb 1,1-6');
    // Sem tabela, nada (a tela mostra só o botão da CNBB).
    expect(readingsFor(dayOf(d(2027, 7, 13), santoral), const {}), isNull);
  });
}
