import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/supporter/supporter.dart';
import 'package:rosario_vivo/features/supporter/trial_reminder.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_billing.dart';
import '../../helpers/fake_notifier.dart';

Future<void> scrollTo(WidgetTester t, Finder f) =>
    t.scrollUntilVisible(f, 300, scrollable: find.byType(Scrollable).last);

void main() {
  testWidgets('from_today_month_calendar_buy_then_opens', (t) async {
    final billing = FakeBilling();
    await pumpApp(t, billing: billing);
    final item = find.text('Ver o mês inteiro');
    await t.scrollUntilVisible(item, 300);
    await t.tap(item);
    await t.pumpAndSettle();
    expect(find.text('Seja Apoiador'), findsOneWidget);
    await scrollTo(t, find.text('Apoiar'));
    await t.tap(find.text('Apoiar'));
    await t.pumpAndSettle();
    expect(billing.boughtPlans, [SupporterPlan.annual]);
    expect(find.text('Seja Apoiador'), findsNothing);
    expect(find.text('Dezembro de 2026'), findsOneWidget);
  });

  testWidgets('from_me_life_plan_buy_then_opens', (t) async {
    final billing = FakeBilling();
    await pumpApp(t, billing: billing);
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
    await scrollTo(t, find.text('Apoiar'));
    await t.tap(find.text('Apoiar'));
    await t.pumpAndSettle();
    expect(find.text('Seja Apoiador'), findsNothing);
    expect(find.text('Dezembro de 2026'), findsOneWidget);
    expect(find.byKey(const Key('life-prev')), findsOneWidget);
  });

  testWidgets('app_schedules_trial_reminder_for_trial_supporter', (t) async {
    final notifier = FakeNotifier();
    await pumpApp(
      t,
      notifier: notifier,
      billing: FakeBilling(
        current: Supporter(
          active: true,
          inTrial: true,
          willRenew: true,
          expiresAt: DateTime.utc(2026, 12, 16, 10),
        ),
      ),
    );
    final s = notifier.scheduled[kTrialEndingNotifId];
    expect(s, isNotNull);
    expect(s!.at.toUtc(), DateTime.utc(2026, 12, 14, 10));
  });
}
