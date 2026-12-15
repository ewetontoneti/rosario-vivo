import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/link_port.dart';
import 'package:rosario_vivo/core/router.dart';
import 'package:rosario_vivo/features/supporter/supporter.dart';
import 'package:rosario_vivo/features/supporter/supporter_providers.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_billing.dart';
import '../../helpers/fake_link_port.dart';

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
      await scrollTo(t, find.textContaining(price));
      expect(find.textContaining(price), findsOneWidget);
    }
    expect(find.text('7 dias grátis'), findsNWidgets(2));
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
}
