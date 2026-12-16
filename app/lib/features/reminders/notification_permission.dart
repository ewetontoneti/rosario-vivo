import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'notifier_port.dart';

/// Se o celular deixa o app mostrar avisos: true, false, ou null enquanto
/// não se sabe (ou se a consulta falhou). Conferido ao abrir e ao voltar ao
/// app, porque a pessoa pode tirar a permissão nos ajustes do celular.
class NotificationPermissionNotifier extends Notifier<bool?> {
  @override
  bool? build() {
    unawaited(refresh());
    return null;
  }

  Future<void> refresh() async {
    bool? v;
    try {
      v = await ref.read(notifierProvider).permissionGranted();
    } catch (e) {
      debugPrint('Avisos: falha ao conferir a permissão: $e');
    }
    if (ref.mounted) state = v;
  }

  /// Já permitido, ou pede agora. Devolve se ficou permitido.
  Future<bool> ensure() async {
    final port = ref.read(notifierProvider);
    bool ok;
    try {
      ok = await port.permissionGranted() || await port.requestPermission();
    } catch (e) {
      debugPrint('Avisos: falha ao pedir permissão: $e');
      ok = false;
    }
    if (ref.mounted) state = ok;
    return ok;
  }
}

final notificationPermissionProvider =
    NotifierProvider<NotificationPermissionNotifier, bool?>(
      NotificationPermissionNotifier.new,
    );
