import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/prefs.dart';
import '../../core/review_port.dart';

const _doneKey = 'avaliacao.tercos';
const _askedKey = 'avaliacao.pedida';

/// Pede a avaliação pela loja uma única vez, depois do 5º terço concluído,
/// e nunca no mesmo dia em que um convite de oferta apareceu.
class ReviewPrompt {
  ReviewPrompt(this._ref);
  final Ref _ref;

  static const afterRosaries = 5;

  /// Chamado a cada terço concluído. [allowed] é falso em dia de silêncio,
  /// no modo igreja/dormir ou quando um convite apareceu hoje: nesses casos
  /// só conta o terço e fica para a próxima vez.
  Future<void> rosaryDone({required bool allowed}) async {
    final prefs = _ref.read(sharedPreferencesProvider);
    final n = (prefs.getInt(_doneKey) ?? 0) + 1;
    await prefs.setInt(_doneKey, n);
    if (!allowed || n < afterRosaries) return;
    if (prefs.getBool(_askedKey) ?? false) return;
    await prefs.setBool(_askedKey, true);
    await _ref.read(reviewPortProvider).requestReview();
  }
}

final reviewPromptProvider = Provider<ReviewPrompt>(ReviewPrompt.new);
