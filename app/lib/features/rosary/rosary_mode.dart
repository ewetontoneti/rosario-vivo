import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/prefs.dart';

/// Modos do terço em voz. Carro: fala sozinho, letras enormes, tela acesa.
/// Dormir: fala sozinho, tela escura, para no fim.
enum RosaryMode { normal, carro, dormir }

const _key = 'terco.modo';

class RosaryModeNotifier extends Notifier<RosaryMode> {
  @override
  RosaryMode build() {
    final name = ref.watch(sharedPreferencesProvider).getString(_key);
    return RosaryMode.values.firstWhere(
      (m) => m.name == name,
      orElse: () => RosaryMode.normal,
    );
  }

  void set(RosaryMode m) {
    state = m;
    ref.read(sharedPreferencesProvider).setString(_key, m.name);
  }
}

final rosaryModeProvider = NotifierProvider<RosaryModeNotifier, RosaryMode>(
  RosaryModeNotifier.new,
);
