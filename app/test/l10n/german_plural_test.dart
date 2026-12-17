import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/l10n/app_localizations_de.dart';

void main() {
  final l = AppLocalizationsDe();

  test('plural alemão: um e outros dias de novena', () {
    expect(l.lifePlanNovenaDays(1), contains('1'));
    expect(l.lifePlanNovenaDays(2), contains('2'));
    expect(l.lifePlanNovenaDays(1), isNot(l.lifePlanNovenaDays(2)));
    expect(l.lifePlanNovenaDays(5), contains('5'));
  });

  test('toda mensagem alemã com plural tem só one e other', () {
    final arb =
        jsonDecode(File('lib/l10n/app_de.arb').readAsStringSync())
            as Map<String, dynamic>;
    var found = 0;
    for (final e in arb.entries) {
      final v = e.value;
      if (e.key.startsWith('@') || v is! String || !v.contains('plural')) {
        continue;
      }
      found++;
      for (final f in ['one{', 'other{']) {
        expect(v, contains(f), reason: '${e.key} sem $f');
      }
      for (final f in ['few{', 'many{', 'zero{', 'two{']) {
        expect(v, isNot(contains(f)), reason: '${e.key} tem $f');
      }
    }
    expect(found, greaterThan(0));
  });

  test('nome do app em alemão sem acento e sem "Rosário"', () {
    expect(l.appTitle, 'Rosario Vivo');
    final arb = File('lib/l10n/app_de.arb').readAsStringSync();
    expect(arb, isNot(contains('Rosário')));
    expect(l.languageDe, 'Deutsch');
  });

  test('tratamento por "du": nenhum "Sie/Ihr" de cortesia nas telas', () {
    final arb =
        jsonDecode(File('lib/l10n/app_de.arb').readAsStringSync())
            as Map<String, dynamic>;
    final formal = RegExp(r'\b(Sie|Ihr|Ihre|Ihnen|Ihrem|Ihren|Ihrer|Ihres)\b');
    for (final e in arb.entries) {
      if (e.key.startsWith('@') || e.value is! String) continue;
      expect(formal.hasMatch(e.value as String), isFalse, reason: e.key);
    }
  });
}
