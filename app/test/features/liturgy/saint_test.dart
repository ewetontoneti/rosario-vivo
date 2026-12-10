import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:rosario_vivo/features/prayers/prayers_content.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fixed_clock.dart';

const antonio = 'Santo Antônio, presbítero e doutor da Igreja';

Finder listScroll() => find
    .descendant(of: find.byType(ListView), matching: find.byType(Scrollable))
    .first;

void main() {
  testWidgets('shows_saint', (t) async {
    await pumpApp(t, clock: FixedClock(DateTime(2027, 6, 13, 9)));
    final name = find.text(antonio);
    await t.scrollUntilVisible(name, 300, scrollable: listScroll());
    expect(find.text('Santo do dia'), findsOneWidget);
    expect(name, findsOneWidget);
    final more = find.text('Ler mais');
    await t.scrollUntilVisible(more, 300, scrollable: listScroll());
    await t.ensureVisible(more);
    await t.pumpAndSettle();
    await t.tap(more);
    await t.pumpAndSettle();
    expect(find.text('Ler menos'), findsOneWidget);
  });

  testWidgets('next_day_screen', (t) async {
    await pumpApp(t, clock: FixedClock(DateTime(2027, 6, 12, 9)));
    GoRouter.of(
      t.element(find.byType(Scaffold).last),
    ).go('/hoje/dia/2027-06-13');
    await t.pumpAndSettle();
    final name = find.text(antonio);
    await t.scrollUntilVisible(name, 300, scrollable: listScroll());
    expect(name, findsOneWidget);
  });

  testWidgets('no_saint', (t) async {
    await pumpApp(t, clock: FixedClock(DateTime(2027, 6, 10, 9)));
    expect(find.text('Santo do dia'), findsNothing);
    expect(find.text('Terço de hoje'), findsOneWidget);
  });

  testWidgets('broken_file', (t) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2027, 6, 13, 9)),
      extra: [saintsProvider.overrideWith((ref) async => throw 'ruim')],
    );
    expect(find.text('Santo do dia'), findsNothing);
    expect(find.text('Terço de hoje'), findsOneWidget);
  });
}
