import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/offering/offer_throttle.dart';
import 'package:rosario_vivo/features/offering/offering.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fixed_clock.dart';

void main() {
  test('offer_throttle', () async {
    final clock = FixedClock(kTestNow);
    final c = ProviderContainer(overrides: await testOverrides(clock: clock));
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
    expect(
      [for (final a in TipAmount.values) a.productId],
      ['oferta_5', 'oferta_10', 'oferta_20', 'oferta_50'],
    );
  });
}
