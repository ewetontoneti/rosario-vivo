import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:rosario_vivo/features/liturgy/month_screen.dart';

import '../../helpers/app_harness.dart';

Future<void> openMonth(WidgetTester t) async {
  final item = find.text('Ver o mês inteiro');
  await t.scrollUntilVisible(item, 300);
  await t.tap(item);
  await t.pumpAndSettle();
}

void main() {
  test('monthDayKeys', () {
    expect(monthDayKeys(2028, 2).length, 29);
    expect(monthDayKeys(2027, 2).length, 28);
    expect(monthDayKeys(2026, 12).last, '2026-12-31');
    expect(monthDayKeys(2026, 12).first, '2026-12-01');
  });

  testWidgets('mes_inteiro_aberto_para_todos', (t) async {
    await pumpApp(t);
    await openMonth(t);
    expect(find.text('Dezembro de 2026'), findsOneWidget);
    expect(find.byIcon(Icons.lock_outline), findsNothing);
  });

  testWidgets('mes_mostra_os_dias', (t) async {
    await pumpApp(t);
    await openMonth(t);
    expect(find.text('Dezembro de 2026'), findsOneWidget);
    final row = find.byKey(const Key('month-day-2026-12-25'));
    await t.scrollUntilVisible(row, 300);
    expect(
      find.descendant(of: row, matching: find.text('Natal do Senhor')),
      findsOneWidget,
    );
  });

  testWidgets('next_month_crosses_year', (t) async {
    await pumpApp(t);
    await openMonth(t);
    await t.tap(find.byKey(const Key('month-next')));
    await t.pumpAndSettle();
    expect(find.text('Janeiro de 2027'), findsOneWidget);
    await t.tap(find.byKey(const Key('month-prev')));
    await t.pumpAndSettle();
    expect(find.text('Dezembro de 2026'), findsOneWidget);
  });

  testWidgets('tapping_a_day_then_back_returns_to_month', (t) async {
    await pumpApp(t);
    await openMonth(t);
    final row = find.byKey(const Key('month-day-2026-12-25'));
    await t.scrollUntilVisible(row, 300);
    await t.tap(row);
    await t.pumpAndSettle();
    expect(find.text('Dezembro de 2026'), findsNothing);
    GoRouter.of(t.element(find.byType(Scaffold).last)).pop();
    await t.pumpAndSettle();
    expect(find.text('Dezembro de 2026'), findsOneWidget);
  });
}
