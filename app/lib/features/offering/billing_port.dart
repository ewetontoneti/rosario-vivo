import 'offering.dart';

/// Porta da loja (Google Play e App Store via RevenueCat). Trocada por uma
/// falsa nos testes e pela [NoStoreBilling] quando o app não tem a chave.
abstract class BillingPort {
  /// Valores da oferta avulsa com o preço da loja; vazio sem loja.
  Future<List<TipOffer>> tips();

  /// Compra uma oferta avulsa (pode repetir quantas vezes quiser).
  Future<PurchaseOutcome> buyTip(TipAmount amount);
}

/// Sem loja: nunca trava, só diz que não há o que comprar.
class NoStoreBilling implements BillingPort {
  const NoStoreBilling();

  @override
  Future<List<TipOffer>> tips() async => const [];

  @override
  Future<PurchaseOutcome> buyTip(TipAmount amount) async =>
      PurchaseOutcome.unavailable;
}
