import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/l10n/app_localizations_pl.dart';

void main() {
  final l = AppLocalizationsPl();

  test('plural polonês: 1, 2, 5, 12, 22 e 25 dias de novena', () {
    expect(l.lifePlanNovenaDays(1), '1 dzień nowenny');
    expect(l.lifePlanNovenaDays(2), '2 dni nowenny');
    expect(l.lifePlanNovenaDays(5), '5 dni nowenny');
    expect(l.lifePlanNovenaDays(12), '12 dni nowenny');
    expect(l.lifePlanNovenaDays(22), '22 dni nowenny');
    expect(l.lifePlanNovenaDays(25), '25 dni nowenny');
  });

  test('plural polonês: dias com terço no mês', () {
    expect(l.lifePlanRosaryDays(1), 'W tym miesiącu: 1 dzień z różańcem');
    for (final n in [2, 5, 12, 22, 25]) {
      expect(l.lifePlanRosaryDays(n), 'W tym miesiącu: $n dni z różańcem');
    }
  });

  test('toda mensagem polonesa com plural tem one, few, many e other', () {
    final arb =
        jsonDecode(File('lib/l10n/app_pl.arb').readAsStringSync())
            as Map<String, dynamic>;
    var found = 0;
    for (final e in arb.entries) {
      final v = e.value;
      if (e.key.startsWith('@') || v is! String || !v.contains('plural')) {
        continue;
      }
      found++;
      for (final f in ['one{', 'few{', 'many{', 'other{']) {
        expect(v, contains(f), reason: '${e.key} sem $f');
      }
    }
    expect(found, greaterThan(0));
  });

  test('nome do app em polonês sem acento e sem "Rosário"', () {
    expect(l.appTitle, 'Rosario Vivo');
    final arb = File('lib/l10n/app_pl.arb').readAsStringSync();
    expect(arb, isNot(contains('Rosário')));
    expect(l.languagePl, 'Polski');
  });
}
