import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import 'billing_port.dart';
import 'offering.dart';

/// Loja real: Google Play e App Store via RevenueCat. Só busca e compra os
/// produtos avulsos (oferta), sem assinatura.
class RevenueCatBilling implements BillingPort {
  RevenueCatBilling(this._apiKey);
  final String _apiKey;

  Future<void>? _ready;

  Future<void> _init() =>
      _ready ??= Purchases.configure(PurchasesConfiguration(_apiKey))
          .catchError((Object e, StackTrace st) {
            _ready = null; // deixa "Tentar de novo" configurar outra vez
            // Repassa o erro com o rastro original (rethrow não vale aqui).
            Error.throwWithStackTrace(e, st);
          });

  /// Traduz o erro da loja no resultado da compra.
  static PurchaseOutcome _outcomeFor(PlatformException e) {
    return switch (PurchasesErrorHelper.getErrorCode(e)) {
      PurchasesErrorCode.purchaseCancelledError => PurchaseOutcome.cancelled,
      PurchasesErrorCode.paymentPendingError => PurchaseOutcome.pending,
      PurchasesErrorCode.productAlreadyPurchasedError ||
      PurchasesErrorCode.receiptAlreadyInUseError =>
        PurchaseOutcome.alreadyOwned,
      PurchasesErrorCode.purchaseNotAllowedError ||
      PurchasesErrorCode.storeProblemError ||
      PurchasesErrorCode.networkError ||
      PurchasesErrorCode.configurationError ||
      PurchasesErrorCode.productNotAvailableForPurchaseError =>
        PurchaseOutcome.unavailable,
      _ => PurchaseOutcome.failed,
    };
  }

  /// Produtos avulsos achados na loja, na ordem 5, 10, 20, 50.
  Future<List<StoreProduct>> _tipProducts() async {
    await _init();
    return Purchases.getProducts([
      for (final a in TipAmount.values) a.productId,
    ], productCategory: ProductCategory.nonSubscription);
  }

  @override
  Future<List<TipOffer>> tips() async {
    try {
      final found = await _tipProducts();
      return [
        for (final a in TipAmount.values)
          for (final p in found)
            if (p.identifier == a.productId)
              TipOffer(amount: a, price: p.priceString),
      ];
    } catch (e) {
      debugPrint('RevenueCat tips: $e');
      return const [];
    }
  }

  @override
  Future<PurchaseOutcome> buyTip(TipAmount amount) async {
    try {
      final found = await _tipProducts();
      final p = found.where((p) => p.identifier == amount.productId);
      if (p.isEmpty) return PurchaseOutcome.unavailable;
      await Purchases.purchase(PurchaseParams.storeProduct(p.first));
      return PurchaseOutcome.success;
    } on PlatformException catch (e) {
      return _outcomeFor(e);
    } catch (e) {
      debugPrint('RevenueCat buyTip: $e');
      return PurchaseOutcome.failed;
    }
  }
}
