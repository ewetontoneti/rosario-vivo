import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/link_port.dart';
import 'package:rosario_vivo/core/router.dart';
import 'package:rosario_vivo/core/site.dart';
import 'package:rosario_vivo/features/supporter/supporter.dart';
import 'package:rosario_vivo/features/supporter/trial_reminder.dart';
import 'package:rosario_vivo/features/supporter/supporter_providers.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_billing.dart';
import '../../helpers/fake_link_port.dart';
import '../../helpers/fake_notifier.dart';

const _storeDown =
    'Não foi possível falar com a loja agora. Confira a internet e tente de novo.';
const _restoreNone = 'Nenhuma compra encontrada nesta conta da loja.';
const _pending =
    'Pagamento em análise. Os extras abrem assim que a loja confirmar.';

ProviderContainer containerOf(WidgetTester t) =>
    ProviderScope.containerOf(t.element(find.byType(Scaffold).first));

Future<void> open(WidgetTester t, String route) async {
  containerOf(t).read(routerProvider).push(route);
  await t.pumpAndSettle();
}

Future<void> scrollTo(WidgetTester t, Finder f) =>
    t.scrollUntilVisible(f, 300, scrollable: find.byType(Scrollable).last);

final _active = Supporter(
  active: true,
  willRenew: true,
  expiresAt: DateTime.utc(2099),
);

void main() {
  testWidgets('shows_store_prices', (t) async {
    await pumpApp(t, billing: FakeBilling());
    await open(t, '/eu/apoiador');
    for (final title in [
      'Calendário do mês inteiro',
      'Temas de cores',
      'Plano de Vida',
    ]) {
      await scrollTo(t, find.text(title));
      expect(find.text(title), findsOneWidget);
    }
    for (final price in [r'R$ 4,99', r'R$ 24,90', r'R$ 49,90']) {
      await scrollTo(t, find.textContaining(price).first);
      expect(find.textContaining(price), findsWidgets);
    }
    expect(find.text('R\$ 24,90 por ano'), findsOneWidget);
    expect(find.text('R\$ 4,99 por mês'), findsOneWidget);
    expect(
      find.text('7 dias grátis; depois, R\$ 24,90 por ano'),
      findsOneWidget,
    );
    expect(
      find.text('7 dias grátis; depois, R\$ 4,99 por mês'),
      findsOneWidget,
    );
  });

  testWidgets('store_down_message', (t) async {
    await pumpApp(t, billing: FakeBilling(storeDown: true));
    await open(t, '/eu/apoiador');
    expect(find.text(_storeDown), findsOneWidget);
    await scrollTo(t, find.text('Restaurar compra'));
    await t.tap(find.text('Restaurar compra'));
    await t.pumpAndSettle();
    expect(find.text(_storeDown), findsWidgets);
    expect(find.text(_restoreNone), findsNothing);
  });

  testWidgets('restore_none', (t) async {
    await pumpApp(t, billing: FakeBilling());
    await open(t, '/eu/apoiador');
    await scrollTo(t, find.text('Restaurar compra'));
    await t.tap(find.text('Restaurar compra'));
    await t.pumpAndSettle();
    expect(find.text(_restoreNone), findsOneWidget);
  });

  testWidgets('pending_does_not_unlock', (t) async {
    await pumpApp(t, billing: FakeBilling(nextBuy: PurchaseOutcome.pending));
    await open(t, '/eu/apoiador');
    await scrollTo(t, find.text('Apoiar'));
    await t.tap(find.text('Apoiar'));
    await t.pumpAndSettle();
    expect(find.text(_pending), findsOneWidget);
    expect(containerOf(t).read(isSupporterProvider), isFalse);
  });

  testWidgets('supporter_sees_manage', (t) async {
    final link = FakeLinkPort();
    await pumpApp(
      t,
      billing: FakeBilling(current: _active),
      extra: [linkPortProvider.overrideWithValue(link)],
    );
    await open(t, '/eu/apoiador');
    expect(find.text('Você é Apoiador. Obrigado!'), findsOneWidget);
    await scrollTo(t, find.text('Gerenciar ou cancelar'));
    await t.tap(find.text('Gerenciar ou cancelar'));
    await t.pumpAndSettle();
    expect(link.opened.single.host, 'play.google.com');
  });

  testWidgets('tip_buys', (t) async {
    final billing = FakeBilling();
    await pumpApp(t, billing: billing);
    await open(t, '/eu/oferta');
    await t.tap(find.textContaining(r'R$ 10'));
    await t.pumpAndSettle();
    expect(billing.boughtTips, [TipAmount.ten]);
    expect(find.text('Deus lhe pague pela oferta!'), findsOneWidget);
  });

  testWidgets('big_text_scrolls', (t) async {
    await pumpApp(t, prefs: {'display.textScale': 2.0}, billing: FakeBilling());
    await open(t, '/eu/apoiador');
    await scrollTo(t, find.text('Restaurar compra'));
    expect(find.text('Restaurar compra'), findsOneWidget);
    expect(t.takeException(), isNull);
    await t.tap(find.byType(BackButton));
    await t.pumpAndSettle();
    await open(t, '/eu/oferta');
    await scrollTo(t, find.textContaining(r'R$ 20'));
    expect(t.takeException(), isNull);
  });

  testWidgets('store_notices_and_links', (t) async {
    final link = FakeLinkPort();
    await pumpApp(
      t,
      billing: FakeBilling(),
      extra: [linkPortProvider.overrideWithValue(link)],
    );
    await open(t, '/eu/apoiador');
    await scrollTo(t, find.text('Termos de uso'));
    expect(
      find.text('Cancele quando quiser na Play Store, em Assinaturas.'),
      findsOneWidget,
    );
    expect(find.textContaining('renova sozinha'), findsOneWidget);
    expect(find.textContaining('até 24 horas antes'), findsOneWidget);
    await t.tap(find.text('Termos de uso'));
    await t.pumpAndSettle();
    await t.tap(find.text('Política de privacidade'));
    await t.pumpAndSettle();
    expect(link.opened, [
      Uri.parse('$kSiteUrl/termos.html'),
      Uri.parse('$kSiteUrl/privacidade.html'),
    ]);
  });

  testWidgets('trial_buy_asks_notice_permission', (t) async {
    final notifier = FakeNotifier();
    await pumpApp(
      t,
      notifier: notifier,
      billing: FakeBilling(
        afterBuy: Supporter(
          active: true,
          inTrial: true,
          willRenew: true,
          expiresAt: DateTime.utc(2026, 12, 16, 10),
        ),
      ),
    );
    await open(t, '/eu/apoiador');
    await scrollTo(t, find.text('Apoiar'));
    await t.tap(find.text('Apoiar'));
    await t.pumpAndSettle();
    expect(
      find.text(
        'Para avisar 2 dias antes do fim do teste, o app precisa poder mandar avisos.',
      ),
      findsOneWidget,
    );
    expect(notifier.requests, 0);
    await t.tap(find.text('Continuar'));
    await t.pumpAndSettle();
    expect(notifier.requests, 1);
    expect(notifier.scheduled.containsKey(kTrialEndingNotifId), isTrue);
  });

  testWidgets('paid_buy_does_not_ask_permission', (t) async {
    final notifier = FakeNotifier();
    await pumpApp(t, notifier: notifier, billing: FakeBilling());
    await open(t, '/eu/apoiador');
    await scrollTo(t, find.text('Apoiar'));
    await t.tap(find.text('Apoiar'));
    await t.pumpAndSettle();
    expect(find.textContaining('Para avisar 2 dias'), findsNothing);
    expect(notifier.requests, 0);
  });

  testWidgets('already_owned_but_nothing_to_restore', (t) async {
    await pumpApp(
      t,
      billing: FakeBilling(nextBuy: PurchaseOutcome.alreadyOwned),
    );
    await open(t, '/eu/apoiador');
    await scrollTo(t, find.text('Apoiar'));
    await t.tap(find.text('Apoiar'));
    await t.pumpAndSettle();
    expect(find.text(_restoreNone), findsOneWidget);
    expect(find.text(_storeDown), findsNothing);
  });

  testWidgets('store_down_try_again_supporter_and_tip', (t) async {
    final billing = FakeBilling(storeDown: true);
    await pumpApp(t, billing: billing);
    await open(t, '/eu/apoiador');
    expect(find.text('Tentar de novo'), findsOneWidget);
    billing.storeDown = false;
    await t.tap(find.text('Tentar de novo'));
    await t.pumpAndSettle();
    expect(find.text('Tentar de novo'), findsNothing);
    await scrollTo(t, find.text(r'R$ 24,90 por ano'));
    await t.tap(find.byType(BackButton));
    await t.pumpAndSettle();

    billing.storeDown = true;
    await open(t, '/eu/oferta');
    expect(find.text('Tentar de novo'), findsOneWidget);
    billing.storeDown = false;
    await t.tap(find.text('Tentar de novo'));
    await t.pumpAndSettle();
    expect(find.textContaining(r'R$ 10'), findsOneWidget);
  });

  testWidgets('active_shows_renewal_dates', (t) async {
    Future<void> check(Supporter s, String text) async {
      await pumpApp(t, billing: FakeBilling(current: s));
      await open(t, '/eu/apoiador');
      expect(find.text(text), findsOneWidget);
      await t.pumpWidget(const SizedBox());
    }

    final exp = DateTime.utc(2026, 12, 31, 15);
    await check(
      Supporter(active: true, willRenew: true, expiresAt: exp),
      'Renova em 31/12/2026',
    );
    await check(
      Supporter(active: true, expiresAt: exp),
      'Termina em 31/12/2026',
    );
    await check(
      Supporter(active: true, inTrial: true, willRenew: true, expiresAt: exp),
      'Teste grátis até 31/12/2026',
    );
  });
}
