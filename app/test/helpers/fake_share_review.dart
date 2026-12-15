import 'package:rosario_vivo/core/review_port.dart';
import 'package:rosario_vivo/core/share_port.dart';

/// Compartilhar falso: só lembra o que foi pedido.
class FakeSharePort implements SharePort {
  final shared = <String>[];

  @override
  Future<void> shareText(String text) async => shared.add(text);
}

/// Avaliação falsa: conta os pedidos.
class FakeReviewPort implements ReviewPort {
  int requests = 0;
  int storeOpens = 0;

  @override
  Future<void> requestReview() async => requests++;

  @override
  Future<void> openStoreListing() async => storeOpens++;
}
