import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/supporter/offer_throttle.dart';
import 'package:rosario_vivo/features/supporter/supporter.dart';
import 'package:rosario_vivo/features/supporter/supporter_providers.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_billing.dart';
import '../../helpers/fixed_clock.dart';

Future<ProviderContainer> _container(
  FakeBilling billing, {
  Map<String, Object> prefs = const {},
}) async {
  final c = ProviderContainer(
    overrides: await testOverrides(prefs: prefs, billing: billing),
  );
  addTearDown(c.dispose);
  return c;
}

void main() {
  group('isSupporter', () {
    final now = DateTime.utc(2026, 12, 9, 10);
    test('inativo', () => expect(isSupporter(Supporter.none, now), isFalse));
    test('vitalício', () {
      expect(
        isSupporter(const Supporter(active: true, lifetime: true), now),
        isTrue,
      );
    });
    test('vence amanhã', () {
      final s = Supporter(
        active: true,
        expiresAt: now.add(const Duration(days: 1)),
      );
      expect(isSupporter(s, now), isTrue);
    });
    test('venceu ontem', () {
      final s = Supporter(
        active: true,
        expiresAt: now.subtract(const Duration(days: 1)),
      );
      expect(isSupporter(s, now), isFalse);
    });
    test('ativo sem vencimento', () {
      expect(isSupporter(const Supporter(active: true), now), isTrue);
    });
  });

  test('cache_offline: loja fora, usa a cópia guardada', () async {
    final cache = jsonEncode(
      Supporter(active: true, expiresAt: DateTime.utc(2099)).toJson(),
    );
    final c = await _container(
      FakeBilling(storeDown: true),
      prefs: {'supporter.cache': cache},
    );
    expect(c.read(isSupporterProvider), isTrue);
    await c.read(supporterProvider.notifier).refresh();
    expect(c.read(isSupporterProvider), isTrue);
  });

  test('buy_already_owned_restores', () async {
    final c = await _container(
      FakeBilling(
        current: Supporter(active: true, expiresAt: DateTime.utc(2099)),
        nextBuy: PurchaseOutcome.alreadyOwned,
      ),
    );
    final out = await c
        .read(supporterProvider.notifier)
        .buy(SupporterPlan.annual);
    expect(out, PurchaseOutcome.success);
  });

  test('restore_store_down não vira "não achou"', () async {
    final c = await _container(FakeBilling(storeDown: true));
    final out = await c.read(supporterProvider.notifier).restore();
    expect(out, RestoreOutcome.unavailable);
  });

  test('offer_throttle', () async {
    final clock = FixedClock(kTestNow);
    final c = ProviderContainer(
      overrides: await testOverrides(clock: clock),
    );
    addTearDown(c.dispose);
    final t = c.read(offerThrottleProvider);
    expect(t.canShowPassive(), isFalse);
    clock.value = kTestNow.add(const Duration(days: 6));
    expect(t.canShowPassive(), isFalse);
    clock.value = kTestNow.add(const Duration(days: 7));
    expect(t.canShowPassive(), isTrue);
    await t.markShown();
    clock.value = kTestNow.add(const Duration(days: 10));
    expect(t.canShowPassive(), isFalse);
  });

  test('tip_product_ids', () {
    expect(TipAmount.ten.productId, 'oferta_10');
    expect(TipAmount.five.productId, 'oferta_5');
    expect(TipAmount.twenty.productId, 'oferta_20');
  });
}
