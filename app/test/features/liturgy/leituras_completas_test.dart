import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/liturgy/calendar.dart';
import 'package:rosario_vivo/features/liturgy/readings.dart';

/// Liturgia sempre certa: todo dia do lançamento em diante tem as
/// referências da 1ª leitura, do salmo e do Evangelho.
void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final table = parseReadings(
    File('assets/conteudo/leituras.json').readAsStringSync(),
  );

  test('todos_os_dias_tem_leituras', () {
    final falhas = <String>[];
    var x = DateTime.utc(2026, 11, 29);
    final fim = DateTime.utc(2030, 12, 31);
    while (!x.isAfter(fim)) {
      final day = dayOf(x, santoral);
      final r = readingsFor(day, table);
      final tipos = {...?r?.map((l) => l.kind)};
      final completo =
          tipos.contains(ReadingKind.first) &&
          tipos.contains(ReadingKind.psalm) &&
          tipos.contains(ReadingKind.gospel);
      if (!completo) {
        final data = x.toIso8601String().substring(0, 10);
        falhas.add('$data ${day.readingsKey} (${day.fallbackKey})');
      }
      x = DateTime.utc(x.year, x.month, x.day + 1);
    }
    expect(falhas, isEmpty, reason: '${falhas.length} dias sem leituras');
  });
}
