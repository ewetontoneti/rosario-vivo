import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/l10n/app_localizations_hu.dart';

void main() {
  final l = AppLocalizationsHu();

  test('plural húngaro: um e outros dias de novena', () {
    expect(l.lifePlanNovenaDays(1), contains('1'));
    expect(l.lifePlanNovenaDays(5), contains('5'));
  });

  test('toda mensagem húngara com plural tem só one e other', () {
    final arb =
        jsonDecode(File('lib/l10n/app_hu.arb').readAsStringSync())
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

  test('nome do app em húngaro sem acento e sem "Rosário"', () {
    expect(l.appTitle, 'Rosario Vivo');
    final arb = File('lib/l10n/app_hu.arb').readAsStringSync();
    expect(arb, isNot(contains('Rosário')));
    expect(l.languageHu, 'Magyar');
  });

  test('nenhum valor do ARB ficou em inglês igual ao app_en', () {
    final hu =
        jsonDecode(File('lib/l10n/app_hu.arb').readAsStringSync())
            as Map<String, dynamic>;
    final en =
        jsonDecode(File('lib/l10n/app_en.arb').readAsStringSync())
            as Map<String, dynamic>;
    final iguais = [
      for (final k in hu.keys)
        if (!k.startsWith('@') &&
            !k.startsWith('language') &&
            k != 'appTitle' &&
            hu[k] is String &&
            (hu[k] as String).length > 12 &&
            hu[k] == en[k])
          k,
    ];
    expect(iguais, isEmpty);
  });
}
