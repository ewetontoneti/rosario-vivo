/// Valores da oferta avulsa (sem assinatura; tudo no app é grátis).
enum TipAmount {
  five('oferta_5'),
  ten('oferta_10'),
  twenty('oferta_20'),
  fifty('oferta_50');

  const TipAmount(this.productId);

  /// Código do produto na loja.
  final String productId;
}

/// Um valor de oferta avulsa com o preço já formatado pela loja.
class TipOffer {
  const TipOffer({required this.amount, required this.price});
  final TipAmount amount;
  final String price;
}

/// Resultado da compra.
enum PurchaseOutcome {
  success,
  cancelled,
  pending,
  failed,
  unavailable,
  alreadyOwned,
}
