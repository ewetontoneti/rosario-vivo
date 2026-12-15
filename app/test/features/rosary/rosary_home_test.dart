import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/rosary/prayer_screen.dart';

import '../../helpers/app_harness.dart';

Future<void> openRosaryTab(WidgetTester t) async {
  await t.tap(find.text('Terço').last);
  await t.pumpAndSettle();
}

void main() {
  testWidgets('home mostra o terço do dia pelo relógio (quarta: gloriosos)', (
    t,
  ) async {
    await pumpApp(t);
    await openRosaryTab(t);
    expect(find.text('Terço de hoje'), findsOneWidget);
    expect(find.text('Mistérios Gloriosos'), findsWidgets);
    expect(find.text('Continuar o terço'), findsNothing);
    await t.tap(find.text('Rezar o terço'));
    await t.pumpAndSettle();
    expect(find.byType(PrayerScreen), findsOneWidget);
    expect(find.text('Sinal da Cruz'), findsOneWidget);
  });

  testWidgets('outros terços: rosário completo e misericórdia', (t) async {
    await pumpApp(t);
    await openRosaryTab(t);
    await t.scrollUntilVisible(
      find.text('Terço da Misericórdia'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await t.tap(find.text('Terço da Misericórdia'));
    await t.pumpAndSettle();
    expect(find.text('Sinal da Cruz'), findsOneWidget);
    for (var i = 0; i < 4; i++) {
      await t.tap(find.byKey(const Key('tap-next')));
      await t.pump();
    }
    expect(find.text('Eterno Pai'), findsOneWidget);
  });

  testWidgets('com sessão em andamento, a aba mostra Continuar e retoma', (
    t,
  ) async {
    await pumpApp(
      t,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"dolorosos","options":{},"index":11}',
      },
    );
    await openRosaryTab(t);
    expect(find.text('Continuar o terço'), findsOneWidget);
    expect(find.text('1º Mistério Doloroso · 2ª Ave-Maria'), findsOneWidget);
    await t.tap(find.text('Continuar o terço'));
    await t.pumpAndSettle();
    expect(find.text('Ave-Maria'), findsOneWidget);
    expect(find.text('1º Mistério Doloroso · 2ª Ave-Maria'), findsOneWidget);
  });
}
