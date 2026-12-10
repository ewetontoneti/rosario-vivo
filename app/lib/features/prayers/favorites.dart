import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/prefs.dart';

const _key = 'oracoes.favoritas';

/// Ids das orações favoritas, na ordem em que foram marcadas.
class FavoritesNotifier extends Notifier<List<String>> {
  @override
  List<String> build() =>
      ref.watch(sharedPreferencesProvider).getStringList(_key) ?? const [];

  void toggle(String id) {
    state = state.contains(id)
        ? [
            for (final x in state)
              if (x != id) x,
          ]
        : [...state, id];
    ref.read(sharedPreferencesProvider).setStringList(_key, state);
  }
}

final favoritesProvider = NotifierProvider<FavoritesNotifier, List<String>>(
  FavoritesNotifier.new,
);
