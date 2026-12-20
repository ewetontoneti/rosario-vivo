import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/l10n/app_localizations_ko.dart';

void main() {
  final l = AppLocalizationsKo();

  test('coreano sem plural: o número muda e a palavra fica igual', () {
    expect(l.lifePlanNovenaDays(1), contains('1'));
    expect(l.lifePlanNovenaDays(5), contains('5'));
    expect(
      l.lifePlanNovenaDays(5).replaceAll('5', ''),
      l.lifePlanNovenaDays(7).replaceAll('7', ''),
    );
  });

  test('toda mensagem coreana com plural tem other e nada de one/few', () {
    final arb =
        jsonDecode(File('lib/l10n/app_ko.arb').readAsStringSync())
            as Map<String, dynamic>;
    var found = 0;
    for (final e in arb.entries) {
      final v = e.value;
      if (e.key.startsWith('@') || v is! String || !v.contains('plural')) {
        continue;
      }
      found++;
      expect(v, contains('other{'), reason: '${e.key} sem other');
      for (final f in ['one{', 'few{', 'many{', 'two{']) {
        expect(v, isNot(contains(f)), reason: '${e.key} tem $f');
      }
    }
    expect(found, greaterThan(0));
  });

  test('nome do app em coreano sem acento e sem "Rosário"', () {
    expect(l.appTitle, 'Rosario Vivo');
    final arb = File('lib/l10n/app_ko.arb').readAsStringSync();
    expect(arb, isNot(contains('Rosário')));
    expect(l.languageKo, '한국어');
  });

  test('ordinal dos mistérios em coreano', () {
    expect(l.mysteryOrdinal('1', 'gozosos'), '환희의 신비 1단');
    expect(l.mysteryOrdinal('4', 'dolorosos'), '고통의 신비 4단');
    expect(l.mysteryOrdinal('5', 'gloriosos'), '영광의 신비 5단');
    expect(l.mysteryOrdinal('2', 'luminosos'), '빛의 신비 2단');
  });
}
