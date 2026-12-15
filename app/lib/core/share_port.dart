import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

/// Abre a folha de compartilhar do aparelho.
abstract class SharePort {
  Future<void> shareText(String text);
}

class SharePlusPort implements SharePort {
  const SharePlusPort();

  @override
  Future<void> shareText(String text) async {
    try {
      await SharePlus.instance.share(ShareParams(text: text));
    } catch (_) {
      // Sem folha de compartilhar no aparelho: nada a fazer.
    }
  }
}

final sharePortProvider = Provider<SharePort>((ref) => const SharePlusPort());
