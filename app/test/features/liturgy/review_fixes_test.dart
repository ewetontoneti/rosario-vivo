import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/liturgy/calendar.dart';
import 'package:rosario_vivo/features/liturgy/readings.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final table = parseReadings(
    File('assets/conteudo/leituras.json').readAsStringSync(),
  );
  List<Reading> on(int y, int m, int dd) =>
      readingsFor(dayOf(d(y, m, dd), santoral), table)!;
  String ref(int y, int m, int dd, ReadingKind k) =>
      on(y, m, dd).firstWhere((r) => r.kind == k).ref;

  test('I1: memórias com leituras próprias', () {
    expect(ref(2026, 8, 29, ReadingKind.gospel), 'Mc 6,17-29');
    expect(ref(2026, 9, 15, ReadingKind.gospel), 'Jo 19,25-27');
    expect(ref(2026, 5, 25, ReadingKind.gospel), 'Jo 19,25-34');
    expect(ref(2026, 6, 11, ReadingKind.first), startsWith('At 11,21b-26'));
    expect(ref(2026, 7, 29, ReadingKind.gospel), 'Jo 11,19-27');
    expect(ref(2027, 1, 26, ReadingKind.first), '2Tm 1,1-8');
    // Memória sem leituras próprias continua com o dia de semana.
    expect(ref(2027, 7, 15, ReadingKind.gospel), isNot(isEmpty));
  });

  test('I2: Transfiguração por ciclo e 2ª leitura no domingo', () {
    expect(ref(2026, 8, 6, ReadingKind.gospel), 'Mt 17,1-9');
    expect(ref(2027, 8, 6, ReadingKind.gospel), 'Mc 9,2-10');
    expect(ref(2028, 8, 6, ReadingKind.gospel), 'Lc 9,28b-36');
    expect(ref(2026, 8, 6, ReadingKind.first), 'Dn 7,9-10.13-14');
    expect(ref(2023, 8, 6, ReadingKind.second), '2Pd 1,16-19');
    expect(ref(2025, 9, 14, ReadingKind.second), 'Fl 2,6-11');
    expect(ref(2025, 2, 2, ReadingKind.second), 'Hb 2,14-18');
  });

  test('M1: memória obrigatória não lista facultativas', () {
    expect(dayOf(d(2026, 5, 25), santoral).optional, isEmpty);
  });
}
