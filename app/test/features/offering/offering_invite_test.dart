import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/app_harness.dart';

Future<void> finishRosary(WidgetTester t) async {
  await t.tap(find.text('Terço').last);
  await t.pumpAndSettle();
  await t.tap(find.text('Rezar o terço'));
  await t.pumpAndSettle();
  for (var i = 0; i < 80; i++) {
    await t.tap(find.byKey(const Key('tap-next')));
    await t.pump();
  }
  await t.pumpAndSettle();
  expect(find.text('Terço concluído'), findsOneWidget);
}

void main() {
  testWidgets('invite_respects_week', (t) async {
    final eightDaysAgo = kTestNow
        .subtract(const Duration(days: 8))
        .millisecondsSinceEpoch;
    await pumpApp(t, prefs: {'offer.firstSeenAt': eightDaysAgo});
    await finishRosary(t);
    expect(find.text('O Rosário Vivo te ajudou hoje?'), findsOneWidget);
    // Voltar e concluir de novo no mesmo dia: não repete o convite.
    await t.tap(find.text('Voltar ao início'));
    await t.pumpAndSettle();
    await finishRosary(t);
    expect(find.text('O Rosário Vivo te ajudou hoje?'), findsNothing);
  });

  testWidgets('invite_button_opens_offer_screen', (t) async {
    final eightDaysAgo = kTestNow
        .subtract(const Duration(days: 8))
        .millisecondsSinceEpoch;
    await pumpApp(t, prefs: {'offer.firstSeenAt': eightDaysAgo});
    await finishRosary(t);
    await t.tap(find.text('Fazer uma oferta'));
    await t.pumpAndSettle();
    expect(
      GoRouter.of(t.element(find.byType(Scaffold).last)).state.uri.path,
      '/eu/oferta',
    );
  });

  testWidgets('invite_not_in_first_week', (t) async {
    await pumpApp(t);
    await finishRosary(t);
    expect(find.text('O Rosário Vivo te ajudou hoje?'), findsNothing);
  });

  for (final entry in {
    'church': {'terco.modoIgreja': true},
    'sleep': {'terco.modo': 'dormir'},
  }.entries) {
    testWidgets('invite_hidden_in_${entry.key}_mode', (t) async {
      final eightDaysAgo = kTestNow
          .subtract(const Duration(days: 8))
          .millisecondsSinceEpoch;
      await pumpApp(
        t,
        prefs: {'offer.firstSeenAt': eightDaysAgo, ...entry.value},
      );
      await t.pumpAndSettle();
      GoRouter.of(
        t.element(find.byType(Scaffold).first),
      ).go('/terco/concluido');
      await t.pumpAndSettle();
      expect(find.text('Terço concluído'), findsOneWidget);
      expect(find.text('O Rosário Vivo te ajudou hoje?'), findsNothing);
      final sp = await SharedPreferences.getInstance();
      expect(sp.getInt('offer.lastShownAt'), isNull);
    });
  }
}
