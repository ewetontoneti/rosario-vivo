import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/liturgy/calendar.dart';
import 'package:rosario_vivo/features/liturgy/rules_loader.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

/// São Pedro de Alcântara (19/10) não é do Calendário Romano Geral: só o
/// Brasil e a Espanha o têm no calendário nacional (memória facultativa,
/// conferido nos calendários de 2026 do gcatholic.org).
void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  const id = 'peter_of_alcantara_priest';

  List<String> idsOf(DateTime x, CalendarRules rules) {
    final l = dayOf(x, santoral, rules: rules);
    return [l.main.id, ...l.optional.map((c) => c.id)];
  }

  CalendarRules country(String code) => rulesFromJson(
    File('assets/conteudo/calendarios/$code.json').readAsStringSync(),
  );

  // 19/10/2027 é terça-feira (dia de semana do Tempo Comum).
  final dia = d(2027, 10, 19);

  test('fica no Brasil e na Espanha', () {
    expect(idsOf(dia, brazilRules), contains(id));
    expect(idsOf(dia, country('ES')), contains(id));
    expect(
      dayOf(dia, santoral, rules: country('ES')).optional.map((c) => c.id),
      containsAll([id, 'paul_of_the_cross_priest']),
    );
  });

  test('não aparece no calendário romano nem nos outros países', () {
    expect(idsOf(dia, romanRules), isNot(contains(id)));
    expect(idsOf(dia, romanRules), contains('paul_of_the_cross_priest'));
    for (final f in Directory('assets/conteudo/calendarios').listSync()) {
      final name = f.uri.pathSegments.last;
      if (!RegExp(r'^[A-Z]{2}\.json$').hasMatch(name)) continue;
      final code = name.substring(0, 2);
      if (code == 'ES') continue;
      expect(idsOf(dia, country(code)), isNot(contains(id)), reason: code);
    }
  });
}
