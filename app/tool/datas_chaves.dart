// Imprime, para cada dia de um intervalo, a chave das leituras que o app usa
// (pelo próprio calendário do app). Serve à conferência das leituras em
// tool/liturgia/leituras.py.
//
// Uso (na pasta app): dart run tool/datas_chaves.dart 2023-11-26 2026-12-15
import 'dart:convert';
import 'dart:io';

import 'package:rosario_vivo/features/liturgy/calendar.dart';
import 'package:rosario_vivo/features/liturgy/readings.dart';

void main(List<String> args) {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final table = parseReadings(
    File('assets/conteudo/leituras.json').readAsStringSync(),
  );
  var x = DateTime.parse('${args[0]}T00:00:00Z');
  final fim = DateTime.parse('${args[1]}T00:00:00Z');
  final out = <String, Object?>{};
  while (!x.isAfter(fim)) {
    final day = dayOf(x, santoral);
    out[x.toIso8601String().substring(0, 10)] = {
      'chave': day.readingsKey,
      'reserva': day.fallbackKey,
      'usada': readingsKeyFor(day, table),
      'celebracao': day.main.id,
      'facultativas': [for (final c in day.optional) c.id],
    };
    x = DateTime.utc(x.year, x.month, x.day + 1);
  }
  stdout.writeln(const JsonEncoder.withIndent(' ').convert(out));
}
