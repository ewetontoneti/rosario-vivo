import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/app_harness.dart';

void main() {
  testWidgets('ajustes do terço: 5 chaves gravam', (t) async {
    await pumpApp(t);
    await t.tap(find.text('Eu').last);
    await t.pumpAndSettle();
    await t.scrollUntilVisible(
      find.text('Ajustes do terço'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await t.tap(find.text('Ajustes do terço'));
    await t.pumpAndSettle();
    for (final label in [
      'Oferecimento',
      'Creio e orações iniciais',
      'Ó meu Jesus (depois do Glória)',
      'Agradecimento',
      'Salve-Rainha',
    ]) {
      expect(find.widgetWithText(SwitchListTile, label), findsOneWidget);
    }
    expect(find.text('Vale a partir do próximo terço'), findsOneWidget);
    await t.tap(find.text('Ó meu Jesus (depois do Glória)'));
    await t.pumpAndSettle();
    final sp = await SharedPreferences.getInstance();
    expect(sp.getString('terco.opcoes'), contains('"oMeuJesus":false'));
  });
}
