import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/l10n/app_localizations_nl.dart';

void main() {
  final l = AppLocalizationsNl();

  test('plural holandês: um e outros dias de novena', () {
    expect(l.lifePlanNovenaDays(1), contains('1'));
    expect(l.lifePlanNovenaDays(5), contains('5'));
  });

  test('toda mensagem holandesa com plural tem só um e outros', () {
    final arb =
        jsonDecode(File('lib/l10n/app_nl.arb').readAsStringSync())
            as Map<String, dynamic>;
    var found = 0;
    for (final e in arb.entries) {
      final v = e.value;
      if (e.key.startsWith('@') || v is! String || !v.contains('plural')) {
        continue;
      }
      found++;
      // Holandês: um (=1 ou one) e outros, como o inglês.
      expect(v, anyOf(contains('=1{'), contains('one{')), reason: e.key);
      expect(v, contains('other{'), reason: '${e.key} sem other');
      for (final f in ['few{', 'many{', 'zero{', 'two{']) {
        expect(v, isNot(contains(f)), reason: '${e.key} tem $f');
      }
    }
    expect(found, greaterThan(0));
  });

  test('nome do app em holandês sem acento e sem "Rosário"', () {
    expect(l.appTitle, 'Rosario Vivo');
    final arb = File('lib/l10n/app_nl.arb').readAsStringSync();
    expect(arb, isNot(contains('Rosário')));
    expect(l.languageNl, 'Nederlands');
  });

  test('nenhum valor do ARB ficou em inglês igual ao app_en', () {
    final nl =
        jsonDecode(File('lib/l10n/app_nl.arb').readAsStringSync())
            as Map<String, dynamic>;
    final en =
        jsonDecode(File('lib/l10n/app_en.arb').readAsStringSync())
            as Map<String, dynamic>;
    final iguais = [
      for (final k in nl.keys)
        if (!k.startsWith('@') &&
            !k.startsWith('language') &&
            k != 'appTitle' &&
            nl[k] is String &&
            (nl[k] as String).length > 12 &&
            nl[k] == en[k])
          k,
    ];
    expect(iguais, isEmpty);
  });
}
