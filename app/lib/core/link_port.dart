import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

/// Abre um link no navegador do aparelho.
abstract class LinkPort {
  /// true se abriu.
  Future<bool> open(Uri uri);
}

class UrlLauncherLinkPort implements LinkPort {
  const UrlLauncherLinkPort();

  @override
  Future<bool> open(Uri uri) async {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }
}

final linkPortProvider = Provider<LinkPort>(
  (ref) => const UrlLauncherLinkPort(),
);
