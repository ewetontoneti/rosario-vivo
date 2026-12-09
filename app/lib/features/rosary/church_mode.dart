import 'package:flutter/painting.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/prefs.dart';

/// Cores do modo igreja: tela preta e texto cinza, para não chamar atenção.
abstract final class ChurchColors {
  static const background = Color(0xFF000000);
  static const text = Color(0xFFB8B8B8);
}

const _key = 'terco.modoIgreja';

class ChurchModeNotifier extends Notifier<bool> {
  @override
  bool build() => ref.watch(sharedPreferencesProvider).getBool(_key) ?? false;

  void toggle() {
    state = !state;
    ref.read(sharedPreferencesProvider).setBool(_key, state);
  }
}

final churchModeProvider = NotifierProvider<ChurchModeNotifier, bool>(
  ChurchModeNotifier.new,
);
