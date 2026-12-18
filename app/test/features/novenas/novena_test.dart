import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fixed_clock.dart';

const antonio = 'Novena de Santo Antônio';

Finder listScroll() => find
    .descendant(of: find.byType(ListView), matching: find.byType(Scrollable))
    .first;

Future<void> go(WidgetTester t, String route) async {
  GoRouter.of(t.element(find.byType(Scaffold).last)).go(route);
  await t.pumpAndSettle();
}

Future<void> tapText(WidgetTester t, String s) async {
  final f = find.text(s);
  await t.scrollUntilVisible(f, 300, scrollable: listScroll());
  await t.tap(f);
  await t.pumpAndSettle();
}

void main() {
  testWidgets('start_and_progress', (t) async {
    await pumpApp(t, clock: FixedClock(DateTime(2027, 6, 1, 9)));
    await go(t, '/oracoes/novenas/santo_antonio');
    await t.tap(find.text('Começar a novena'));
    await t.pumpAndSettle();
    expect(find.text('Dia 1 de 9'), findsOneWidget);
    await tapText(t, 'Rezei o dia 1');
    expect(find.text('Rezado hoje'), findsOneWidget);
    expect(find.text('Rezei o dia 2'), findsNothing);
    await go(t, '/oracoes/novenas');
    await go(t, '/oracoes/novenas/santo_antonio');
    expect(find.text('Dia 1 de 9'), findsOneWidget);
  });

  testWidgets('resume_after_gap', (t) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2027, 6, 10, 9)),
      prefs: {'novena.andamento': 'santo_antonio|3|2027-06-01'},
    );
    await go(t, '/oracoes/novenas/santo_antonio');
    expect(find.text('Dia 4 de 9'), findsOneWidget);
    await t.scrollUntilVisible(
      find.text('Rezei o dia 4'),
      300,
      scrollable: listScroll(),
    );
    expect(find.text('Rezei o dia 4'), findsOneWidget);
  });

  testWidgets('finish', (t) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2027, 6, 12, 9)),
      prefs: {'novena.andamento': 'santo_antonio|8|2027-06-11'},
    );
    await go(t, '/oracoes/novenas/santo_antonio');
    await tapText(t, 'Rezei o dia 9');
    expect(find.text('Novena concluída. Deus seja louvado!'), findsOneWidget);
    await go(t, '/hoje');
    expect(find.textContaining(antonio), findsNothing);
  });

  testWidgets('today_card', (t) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2027, 6, 5, 9)),
      prefs: {'novena.andamento': 'santo_antonio|3|2027-06-04'},
    );
    final card = find.text('$antonio · dia 4 de 9');
    await t.scrollUntilVisible(card, 300, scrollable: listScroll());
    expect(card, findsOneWidget);
    await t.tap(find.byKey(const ValueKey('novena-card-pray')));
    await t.pumpAndSettle();
    expect(find.text('Dia 4 de 9'), findsOneWidget);
  });

  testWidgets('upcoming_hint', (t) async {
    await pumpApp(t, clock: FixedClock(DateTime(2027, 9, 30, 9)));
    await t.tap(find.text('Orações').last);
    await t.pumpAndSettle();
    await t.tap(find.text('Novenas'));
    await t.pumpAndSettle();
    final aparecida = find.text('Começa em 03/10');
    await t.scrollUntilVisible(aparecida, 300, scrollable: listScroll());
    expect(aparecida, findsOneWidget);
  });

  testWidgets('novena_do_calendario_em_curso_mostra_andamento', (t) async {
    // Santo Antônio (13/06) começa em 04/06; em 06/06 é o dia 3.
    await pumpApp(t, clock: FixedClock(DateTime(2027, 6, 6, 9)));
    await go(t, '/oracoes/novenas');
    final f = find.text('Em andamento · hoje é o dia 3 de 9');
    await t.scrollUntilVisible(f, 300, scrollable: listScroll());
    expect(f, findsOneWidget);
    expect(find.text('Começa em 04/06'), findsNothing);
    // Aparece no topo da lista, antes das que ainda vão começar.
    final tiles = t.widgetList<ListTile>(find.byType(ListTile)).toList();
    expect((tiles.first.title as Text).data, antonio);
  });

  testWidgets('switch_novena', (t) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2027, 6, 5, 9)),
      prefs: {'novena.andamento': 'santo_antonio|3|2027-06-04'},
    );
    await go(t, '/oracoes/novenas/sao_jose');
    await t.tap(find.text('Começar a novena'));
    await t.pumpAndSettle();
    expect(find.textContaining('Trocar'), findsWidgets);
    await t.tap(find.text('Trocar'));
    await t.pumpAndSettle();
    expect(find.text('Dia 1 de 9'), findsOneWidget);
    await go(t, '/oracoes/novenas/santo_antonio');
    expect(find.text('Começar a novena'), findsOneWidget);
  });

  testWidgets('lista_mostra_o_dia_rezado_hoje', (t) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2027, 6, 5, 9)),
      prefs: {'novena.andamento': 'santo_antonio|1|2027-06-05'},
    );
    await go(t, '/oracoes/novenas');
    final f = find.text('Em andamento · dia 1 de 9');
    await t.scrollUntilVisible(f, 300, scrollable: listScroll());
    expect(f, findsOneWidget);
  });

  testWidgets('lista_em_alemão_mostra_a_data_por_extenso', (t) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2027, 6, 1, 9)),
      prefs: {'pref.language': 'de'},
    );
    await go(t, '/oracoes/novenas');
    final f = find.textContaining(RegExp(r'^Beginnt am \d{1,2}\. [A-Za-zä]+$'));
    expect(f, findsWidgets);
    expect(find.textContaining('Beginnt am 0'), findsNothing);
    expect(find.textContaining('/'), findsNothing);
  });

  Future<void> tapStop(WidgetTester t) async {
    final f = find.text('Parar esta novena');
    await t.scrollUntilVisible(f, 300, scrollable: listScroll());
    await t.drag(listScroll(), const Offset(0, -300));
    await t.pumpAndSettle();
    await t.tap(f);
    await t.pumpAndSettle();
  }

  testWidgets('parar_pede_confirmacao', (t) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2027, 6, 10, 9)),
      prefs: {'novena.andamento': 'santo_antonio|3|2027-06-01'},
    );
    await go(t, '/oracoes/novenas/santo_antonio');
    await tapStop(t);
    expect(find.text('Parar a novena?'), findsOneWidget);
    await t.tap(find.text('Cancelar'));
    await t.pumpAndSettle();
    expect(find.text('Rezei o dia 4'), findsOneWidget);
    await tapStop(t);
    await t.tap(find.text('Parar'));
    await t.pumpAndSettle();
    await t.scrollUntilVisible(
      find.text('Começar a novena'),
      -300,
      scrollable: listScroll(),
    );
    expect(find.text('Começar a novena'), findsOneWidget);
  });
}
