import 'package:rosario_vivo/features/offering/billing_port.dart';
import 'package:rosario_vivo/features/offering/offering.dart';

/// Loja falsa: o teste decide os preços e o resultado da compra.
class FakeBilling implements BillingPort {
  FakeBilling({
    List<TipOffer>? tipList,
    this.nextBuy = PurchaseOutcome.success,
    this.storeDown = false,
  }) : tipList = tipList ?? defaultTips;

  /// Preços em dólar, como a loja mostra em espanhol e inglês.
  static const dollarTips = [
    TipOffer(amount: TipAmount.five, price: r'$0.99'),
    TipOffer(amount: TipAmount.ten, price: r'$1.99'),
    TipOffer(amount: TipAmount.twenty, price: r'$3.99'),
    TipOffer(amount: TipAmount.fifty, price: r'$9.99'),
  ];

  /// Preços em euro, como a loja mostra em português de Portugal, em francês, em italiano e em alemão.
  static const euroTips = [
    TipOffer(amount: TipAmount.five, price: '0,99 €'),
    TipOffer(amount: TipAmount.ten, price: '1,99 €'),
    TipOffer(amount: TipAmount.twenty, price: '3,99 €'),
    TipOffer(amount: TipAmount.fifty, price: '9,99 €'),
  ];

  /// Preços em złoty, como a loja mostra em polonês.
  static const zlotyTips = [
    TipOffer(amount: TipAmount.five, price: '4,99 zł'),
    TipOffer(amount: TipAmount.ten, price: '9,99 zł'),
    TipOffer(amount: TipAmount.twenty, price: '19,99 zł'),
    TipOffer(amount: TipAmount.fifty, price: '49,99 zł'),
  ];

  static const defaultTips = [
    TipOffer(amount: TipAmount.five, price: r'R$ 5,00'),
    TipOffer(amount: TipAmount.ten, price: r'R$ 10,00'),
    TipOffer(amount: TipAmount.twenty, price: r'R$ 20,00'),
    TipOffer(amount: TipAmount.fifty, price: r'R$ 50,00'),
  ];

  List<TipOffer> tipList;
  PurchaseOutcome nextBuy;

  /// Loja sem resposta: os preços vêm vazios.
  bool storeDown;
  final boughtTips = <TipAmount>[];

  @override
  Future<List<TipOffer>> tips() async => storeDown ? const [] : tipList;

  @override
  Future<PurchaseOutcome> buyTip(TipAmount amount) async {
    boughtTips.add(amount);
    return nextBuy;
  }
}
