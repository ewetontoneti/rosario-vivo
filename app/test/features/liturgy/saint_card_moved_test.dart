import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/liturgy/calendar.dart';
import 'package:rosario_vivo/features/liturgy/rules_loader.dart';
import 'package:rosario_vivo/features/liturgy/saint_card.dart';

CalendarRules rulesOf(String code) => rulesFromJson(
  File('assets/conteudo/calendarios/$code.json').readAsStringSync(),
);

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  bool moved(CalendarRules r, int y, int m, int dd) {
    final date = DateTime.utc(y, m, dd);
    final day = dayOf(date, santoral, rules: r, labels: const PtLabels());
    return dateTextMovedAway(r, day, date);
  }

  test('na Alemanha, Áustria e Liechtenstein o texto de 14/5 e 31/5 some', () {
    for (final c in ['DE', 'AT', 'LI']) {
      final r = rulesOf(c);
      for (final y in [2026, 2027, 2028]) {
        expect(moved(r, y, 5, 14), isTrue, reason: '$c $y 14/5');
        expect(moved(r, y, 5, 31), isTrue, reason: '$c $y 31/5');
        // Os outros dias continuam com o texto.
        expect(moved(r, y, 5, 13), isFalse, reason: '$c $y 13/5');
        expect(moved(r, y, 2, 24), isFalse, reason: '$c $y 24/2');
        expect(moved(r, y, 7, 2), isFalse, reason: '$c $y 2/7');
      }
    }
  });

  test('na Suíça e nos EUA o texto de 14/5 e 31/5 fica', () {
    for (final r in [rulesOf('CH'), rulesOf('US')]) {
      expect(moved(r, 2027, 5, 14), isFalse);
      expect(moved(r, 2027, 5, 31), isFalse);
    }
  });

  test('nas Filipinas a Exaltação da Cruz (14/9) continua com o texto', () {
    final ph = rulesOf('PH');
    for (final y in [2026, 2027, 2028]) {
      expect(moved(ph, y, 9, 14), isFalse, reason: '$y');
    }
  });

  test('no Peru o texto de Santa Rosa sai de 23/8 (ela vai para 30/8)', () {
    expect(moved(rulesOf('PE'), 2027, 8, 23), isTrue);
    expect(moved(rulesOf('PE'), 2027, 8, 30), isFalse);
  });
}
