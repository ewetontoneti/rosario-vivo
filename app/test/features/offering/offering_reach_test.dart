import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:rosario_vivo/features/offering/special_days.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fixed_clock.dart';
import 'offering_invite_test.dart' show finishRosary;

String path(WidgetTester t) =>
    GoRouter.of(t.element(find.byType(Scaffold).last)).state.uri.path;

int daysAgo(DateTime now, int n) =>
    now.subtract(Duration(days: n)).millisecondsSinceEpoch;

void main() {
  testWidgets('link_fixo_no_fim_do_terco', (t) async {
    await pumpApp(t);
    await finishRosary(t);
    expect(find.text('O Rosário Vivo te ajudou hoje?'), findsNothing);
    final link = find.widgetWithText(TextButton, '💛 Fazer uma oferta');
    expect(link, findsOneWidget);
    await t.ensureVisible(link);
    await t.tap(link);
    await t.pumpAndSettle();
    expect(path(t), '/ofertar');
  });

  for (final entry in {
    'church': {'terco.modoIgreja': true},
    'sleep': {'terco.modo': 'dormir'},
  }.entries) {
    testWidgets('link_fixo_oculto_no_modo_${entry.key}', (t) async {
      await pumpApp(t, prefs: entry.value);
      await t.pumpAndSettle();
      GoRouter.of(
        t.element(find.byType(Scaffold).first),
      ).go('/terco/concluido');
      await t.pumpAndSettle();
      expect(find.text('Terço concluído'), findsOneWidget);
      expect(find.text('💛 Fazer uma oferta'), findsNothing);
    });
  }

  test('datas_especiais', () {
    for (final d in [
      DateTime(2026, 12, 24),
      DateTime(2026, 12, 25),
      DateTime(2027, 3, 21),
      DateTime(2027, 3, 24),
      DateTime(2027, 3, 28),
      DateTime(2027, 10, 12),
      DateTime(2027, 1, 1),
    ]) {
      expect(isSpecialOfferDay(d), isTrue, reason: '$d');
    }
    for (final d in [
      DateTime(2026, 12, 15),
      DateTime(2027, 3, 20),
      DateTime(2027, 3, 29),
    ]) {
      expect(isSpecialOfferDay(d), isFalse, reason: '$d');
    }
  });

  testWidgets('convite_de_natal', (t) async {
    final now = DateTime(2026, 12, 25, 10);
    await pumpApp(
      t,
      clock: FixedClock(now),
      prefs: {'offer.firstSeenAt': daysAgo(now, 8)},
    );
    await finishRosary(t);
    expect(
      find.text('Feliz e santo Natal! O Rosário Vivo te acompanhou este ano?'),
      findsOneWidget,
    );
    await t.tap(find.text('Voltar ao início'));
    await t.pumpAndSettle();
    await finishRosary(t);
    expect(
      find.text('Feliz e santo Natal! O Rosário Vivo te acompanhou este ano?'),
      findsNothing,
    );
  });

  testWidgets('convite_no_fim_da_novena', (t) async {
    final now = DateTime(2027, 6, 12, 9);
    await pumpApp(
      t,
      clock: FixedClock(now),
      prefs: {
        'novena.andamento': 'santo_antonio|8|2027-06-11',
        'offer.firstSeenAt': daysAgo(now, 8),
      },
    );
    GoRouter.of(
      t.element(find.byType(Scaffold).last),
    ).go('/oracoes/novenas/santo_antonio');
    await t.pumpAndSettle();
    final b = find.text('Rezei o dia 9');
    await t.scrollUntilVisible(
      b,
      300,
      scrollable: find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await t.tap(b);
    await t.pumpAndSettle();
    expect(find.text('Novena concluída. Deus seja louvado!'), findsOneWidget);
    expect(
      find.text('Novena concluída! O Rosário Vivo te ajudou nesses nove dias?'),
      findsOneWidget,
    );
  });

  testWidgets('novena_sem_convite_na_primeira_semana', (t) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2027, 6, 12, 9)),
      prefs: {'novena.andamento': 'santo_antonio|8|2027-06-11'},
    );
    GoRouter.of(
      t.element(find.byType(Scaffold).last),
    ).go('/oracoes/novenas/santo_antonio');
    await t.pumpAndSettle();
    final b = find.text('Rezei o dia 9');
    await t.scrollUntilVisible(
      b,
      300,
      scrollable: find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await t.tap(b);
    await t.pumpAndSettle();
    expect(find.byKey(const ValueKey('offering-invite')), findsNothing);
  });

  testWidgets('aba_ofertar', (t) async {
    await pumpApp(t);
    final bar = find.byType(NavigationBar);
    final labels = [
      for (final d in t.widgetList<NavigationDestination>(
        find.descendant(of: bar, matching: find.byType(NavigationDestination)),
      ))
        d.label,
    ];
    expect(labels, ['Hoje', 'Terço', 'Orações', 'Ofertar', 'Eu']);
    await t.tap(find.descendant(of: bar, matching: find.text('Ofertar')));
    await t.pumpAndSettle();
    expect(path(t), '/ofertar');
    expect(find.text(r'R$ 5,00'), findsOneWidget);
    expect(find.byType(BackButton), findsNothing);
    expect(find.byIcon(Icons.volunteer_activism), findsOneWidget);

    GoRouter.of(t.element(find.byType(Scaffold).last)).go('/eu/oferta');
    await t.pumpAndSettle();
    expect(path(t), '/ofertar');

    await t.tap(find.descendant(of: bar, matching: find.text('Eu')));
    await t.pumpAndSettle();
    expect(find.text('Fazer uma oferta'), findsNothing);
  });

  testWidgets('barra_com_letra_grande_nao_estoura', (t) async {
    await pumpApp(t, prefs: {'display.textScale': 2.0});
    expect(t.takeException(), isNull);
    expect(find.text('Ofertar'), findsOneWidget);
  });
}
