import 'dart:async';

import 'package:rosario_vivo/features/supporter/billing_port.dart';
import 'package:rosario_vivo/features/supporter/supporter.dart';

/// Loja falsa: o teste decide o estado, os preços e o resultado da compra.
/// Padrão: sem apoio ativo e loja funcionando.
class FakeBilling implements BillingPort {
  FakeBilling({
    this.current = Supporter.none,
    List<SupporterOffer>? offerList,
    List<TipOffer>? tipList,
    this.nextBuy = PurchaseOutcome.success,
    this.storeDown = false,
    this.afterBuy,
  }) : offerList = offerList ?? defaultOffers,
       tipList = tipList ?? defaultTips;

  static const defaultOffers = [
    SupporterOffer(
      plan: SupporterPlan.monthly,
      price: r'R$ 4,99',
      hasTrial: true,
    ),
    SupporterOffer(
      plan: SupporterPlan.annual,
      price: r'R$ 24,90',
      hasTrial: true,
    ),
    SupporterOffer(
      plan: SupporterPlan.lifetime,
      price: r'R$ 49,90',
      hasTrial: false,
    ),
  ];

  static const defaultTips = [
    TipOffer(amount: TipAmount.five, price: r'R$ 5,00'),
    TipOffer(amount: TipAmount.ten, price: r'R$ 10,00'),
    TipOffer(amount: TipAmount.twenty, price: r'R$ 20,00'),
  ];

  Supporter current;
  List<SupporterOffer> offerList;
  List<TipOffer> tipList;
  PurchaseOutcome nextBuy;

  /// Loja sem resposta: status/restaurar lançam erro; preços vêm vazios.
  bool storeDown;

  /// Situação depois de uma compra com sucesso (padrão: apoio anual ativo).
  Supporter? afterBuy;
  final boughtPlans = <SupporterPlan>[];
  final boughtTips = <TipAmount>[];
  final _changes = StreamController<Supporter>.broadcast();

  /// Simula a loja avisando uma mudança (ex.: assinatura venceu).
  void emit(Supporter s) {
    current = s;
    _changes.add(s);
  }

  @override
  Stream<Supporter> get changes => _changes.stream;

  @override
  Future<Supporter> status() async {
    if (storeDown) throw const StoreUnavailable();
    return current;
  }

  @override
  Future<List<SupporterOffer>> offers() async =>
      storeDown ? const [] : offerList;

  @override
  Future<List<TipOffer>> tips() async => storeDown ? const [] : tipList;

  @override
  Future<PurchaseOutcome> buy(SupporterPlan plan) async {
    boughtPlans.add(plan);
    if (nextBuy == PurchaseOutcome.success) {
      current =
          afterBuy ??
          Supporter(
            active: true,
            expiresAt: DateTime.utc(2099),
            willRenew: true,
          );
    }
    return nextBuy;
  }

  @override
  Future<PurchaseOutcome> buyTip(TipAmount amount) async {
    boughtTips.add(amount);
    return nextBuy;
  }

  @override
  Future<Supporter> restore() async {
    if (storeDown) throw const StoreUnavailable();
    return current;
  }
}
