import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/liturgy/calendar.dart';
import 'package:rosario_vivo/features/liturgy/rules_loader.dart';

/// Luxemburgo: Nossa Senhora Consoladora dos Aflitos, solenidade no sábado
/// depois do 4º domingo da Páscoa (Ordo das conferências francófonas
/// 2025/2026 e 2026/2027; programa da Octave 2026, cathol.lu).
void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final lu = rulesFromJson(
    File('assets/conteudo/calendarios/LU.json').readAsStringSync(),
  );
  final fr = rulesFromJson(
    File('assets/conteudo/calendarios/FR.json').readAsStringSync(),
  );

  test('Consolatrice des Affligés: sábado depois do 4º domingo da Páscoa', () {
    for (final (y, m, d) in [(2026, 5, 2), (2027, 4, 24), (2028, 5, 13)]) {
      final l = dayOf(DateTime.utc(y, m, d), santoral, rules: lu);
      expect(l.main.id, 'mary_consoler_of_the_afflicted', reason: '$y');
      expect(l.main.rank, Rank.solemnity);
      expect(l.main.color, LitColor.white);
      expect(l.main.name, contains('Consolatrice des Affligés'));
      expect(l.readingsKey, 'LU.mary_consoler_of_the_afflicted');
    }
  });

  test('só no Luxemburgo e só nesse dia', () {
    final other = dayOf(DateTime.utc(2026, 5, 2), santoral, rules: fr);
    expect(other.main.id, isNot('mary_consoler_of_the_afflicted'));
    var count = 0;
    for (
      var x = DateTime.utc(2026);
      x.year < 2027;
      x = x.add(const Duration(days: 1))
    ) {
      if (dayOf(x, santoral, rules: lu).main.id ==
          'mary_consoler_of_the_afflicted') {
        count++;
      }
    }
    expect(count, 1);
  });
}
