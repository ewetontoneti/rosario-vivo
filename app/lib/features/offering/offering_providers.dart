import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'billing_port.dart';
import 'revenuecat_billing.dart';

const _androidKey = String.fromEnvironment('REVENUECAT_ANDROID_KEY');
const _iosKey = String.fromEnvironment('REVENUECAT_IOS_KEY');

/// Cada loja tem a sua chave do RevenueCat (Play: goog_..., Apple: appl_...).
String revenueCatKeyFor(
  TargetPlatform platform, {
  required String android,
  required String ios,
}) => platform == TargetPlatform.iOS ? ios : android;

/// A loja: RevenueCat se o app foi montado com a chave; senão, "sem loja".
final billingProvider = Provider<BillingPort>((ref) {
  final key = revenueCatKeyFor(
    defaultTargetPlatform,
    android: _androidKey,
    ios: _iosKey,
  );
  if (key.isEmpty) return const NoStoreBilling();
  return RevenueCatBilling(key);
});
