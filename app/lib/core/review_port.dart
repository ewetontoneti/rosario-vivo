import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_review/in_app_review.dart';

/// Avaliação do app pela loja.
abstract class ReviewPort {
  /// Pede a avaliação dentro do app (a loja decide se mostra).
  Future<void> requestReview();

  /// Abre a página do app na loja.
  Future<void> openStoreListing();
}

class InAppReviewPort implements ReviewPort {
  const InAppReviewPort();

  @override
  Future<void> requestReview() async {
    try {
      final r = InAppReview.instance;
      if (await r.isAvailable()) await r.requestReview();
    } catch (_) {
      // A loja não respondeu: tudo bem, não insistimos.
    }
  }

  @override
  Future<void> openStoreListing() async {
    try {
      await InAppReview.instance.openStoreListing();
    } catch (_) {}
  }
}

final reviewPortProvider = Provider<ReviewPort>(
  (ref) => const InAppReviewPort(),
);
