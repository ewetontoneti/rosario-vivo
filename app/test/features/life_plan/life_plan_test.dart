import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:rosario_vivo/core/prefs.dart';
import 'package:rosario_vivo/features/life_plan/prayer_log.dart';
import 'package:rosario_vivo/features/supporter/supporter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_billing.dart';
import '../../helpers/fixed_clock.dart';

Future<void> go(WidgetTester t, String route) async {
  GoRouter.of(t.element(find.byType(Scaffold).last)).go(route);
  await t.pumpAndSettle();
}

Future<ProviderContainer> container() async {
  SharedPreferences.setMockInitialValues({});
  return ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(
        await SharedPreferences.getInstance(),
      ),
    ],
  );
}

final apoiador = FakeBilling(current: const Supporter(active: true));

void main() {
  test('log_is_idempotent', () async {
    final c = await container();
    addTearDown(c.dispose);
    final n = c.read(prayerLogProvider.notifier);
    n.log('2026-12-09', PrayerKind.terco);
    n.log('2026-12-09', PrayerKind.terco);
    expect(n.daysWith(2026, 12, PrayerKind.terco), 1);
    expect(n.daysWith(2026, 12, PrayerKind.novena), 0);
  });

  test('corrupt_value_is_empty', () async {
    SharedPreferences.setMockInitialValues({'vida.dias': '{x'});
    final c = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(
          await SharedPreferences.getInstance(),
        ),
      ],
    );
    addTearDown(c.dispose);
    expect(c.read(prayerLogProvider), isEmpty);
  });

  testWidgets('rosary_done_logs', (t) async {
    await pumpApp(t);
    await go(t, '/terco/concluido');
    final sp = await SharedPreferences.getInstance();
    expect(sp.getString('vida.dias'), '{"2026-12-09":["terco"]}');
  });

  testWidgets('novena_logs', (t) async {
    await pumpApp(t, prefs: {'novena.andamento': 'santo_antonio|2|2026-12-08'});
    await go(t, '/oracoes/novenas/santo_antonio');
    final f = find.text('Rezei o dia 3');
    await t.scrollUntilVisible(
      f,
      300,
      scrollable: find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await t.drag(find.byType(ListView).first, const Offset(0, -150));
    await t.pumpAndSettle();
    await t.tap(f);
    await t.pumpAndSettle();
    final sp = await SharedPreferences.getInstance();
    expect(sp.getString('vida.dias'), '{"2026-12-09":["novena"]}');
  });

  testWidgets('free_sees_invite', (t) async {
    await pumpApp(t);
    await t.tap(find.text('Eu'));
    await t.pumpAndSettle();
    final item = find.text('Plano de Vida');
    await t.scrollUntilVisible(
      item,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await t.tap(item);
    await t.pumpAndSettle();
    expect(find.text('Seja Apoiador'), findsOneWidget);
  });

  testWidgets('direct_route_free_shows_only_invite', (t) async {
    await pumpApp(t, prefs: {'vida.dias': '{"2026-12-01":["terco"]}'});
    await go(t, '/eu/plano-de-vida');
    expect(find.text('Ver o Apoiador'), findsOneWidget);
    expect(find.textContaining('Neste mês'), findsNothing);
  });

  testWidgets('supporter_sees_month', (t) async {
    await pumpApp(
      t,
      billing: apoiador,
      prefs: {
        'vida.dias':
            '{"2026-12-01":["terco"],"2026-12-03":["terco","novena"],'
            '"2026-12-05":["terco"],"2026-11-30":["terco"]}',
      },
    );
    await go(t, '/eu/plano-de-vida');
    expect(find.text('Dezembro de 2026'), findsOneWidget);
    expect(find.text('Neste mês: 3 dias com terço'), findsOneWidget);
    expect(find.text('1 dia de novena'), findsOneWidget);
    expect(find.textContaining('equência'), findsNothing);
    await t.tap(find.byKey(const Key('life-prev')));
    await t.pumpAndSettle();
    expect(find.text('Novembro de 2026'), findsOneWidget);
    expect(find.text('Neste mês: 1 dia com terço'), findsOneWidget);
  });

  testWidgets('empty_month_message', (t) async {
    await pumpApp(t, billing: apoiador);
    await go(t, '/eu/plano-de-vida');
    expect(
      find.text('Quando você rezar, os dias aparecem aqui.'),
      findsOneWidget,
    );
  });

  testWidgets('leap_february', (t) async {
    await pumpApp(
      t,
      billing: apoiador,
      clock: FixedClock(DateTime(2028, 2, 29, 10)),
    );
    await go(t, '/terco/concluido');
    final sp = await SharedPreferences.getInstance();
    expect(sp.getString('vida.dias'), '{"2028-02-29":["terco"]}');
    await go(t, '/eu/plano-de-vida');
    expect(find.text('Fevereiro de 2028'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (w) => w.key.toString().startsWith("[<'life-day-2028-02-"),
      ),
      findsNWidgets(29),
    );
    expect(find.byKey(const Key('life-day-2028-02-29')), findsOneWidget);
  });

  testWidgets('big_text_does_not_overflow_and_weekday_letters', (t) async {
    await pumpApp(
      t,
      billing: apoiador,
      prefs: {
        'display.textScale': 2.0,
        'vida.dias':
            '{"2026-12-01":["terco","novena"],"2026-12-03":["terco","novena"]}',
      },
    );
    await go(t, '/eu/plano-de-vida');
    expect(t.takeException(), isNull);
    expect(find.text('S'), findsNWidgets(3));
    expect(find.text('Q'), findsNWidgets(2));
    expect(find.text('T'), findsOneWidget);
    expect(find.text('D'), findsOneWidget);
    for (final name in ['segunda-feira', 'domingo']) {
      expect(
        find.byWidgetPredicate(
          (w) => w is Semantics && w.properties.label == name,
        ),
        findsOneWidget,
      );
    }
  });
}
