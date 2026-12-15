import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/prefs.dart';

const _key = 'vida.dias';

enum PrayerKind { terco, novena }

/// Os dias em que a pessoa rezou, só no aparelho. Chave do dia
/// 'AAAA-MM-DD'. Registra para todos; só o Apoiador vê.
class PrayerLogNotifier extends Notifier<Map<String, Set<PrayerKind>>> {
  @override
  Map<String, Set<PrayerKind>> build() =>
      _decode(ref.watch(sharedPreferencesProvider).getString(_key));

  /// Marca que [kind] foi rezado em [dayKey]. Repetir não muda nada.
  void log(String dayKey, PrayerKind kind) {
    if (state[dayKey]?.contains(kind) ?? false) return;
    state = {
      ...state,
      dayKey: {...?state[dayKey], kind},
    };
    ref.read(sharedPreferencesProvider).setString(_key, _encode(state));
  }

  /// Quantos dias do mês têm [kind].
  int daysWith(int year, int month, PrayerKind kind) {
    final prefix =
        '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}-';
    return state.entries
        .where((e) => e.key.startsWith(prefix) && e.value.contains(kind))
        .length;
  }

  static String _encode(Map<String, Set<PrayerKind>> m) => jsonEncode({
    for (final e in m.entries) e.key: [for (final k in e.value) k.name],
  });

  /// Valor estragado vira vazio, sem erro.
  static Map<String, Set<PrayerKind>> _decode(String? s) {
    if (s == null) return {};
    try {
      final raw = jsonDecode(s);
      if (raw is! Map) return {};
      final out = <String, Set<PrayerKind>>{};
      for (final e in raw.entries) {
        if (e.key is! String || e.value is! List) continue;
        final kinds = {
          for (final n in e.value as List)
            ...PrayerKind.values.where((k) => k.name == n),
        };
        if (kinds.isNotEmpty) out[e.key as String] = kinds;
      }
      return out;
    } catch (_) {
      return {};
    }
  }
}

final prayerLogProvider =
    NotifierProvider<PrayerLogNotifier, Map<String, Set<PrayerKind>>>(
      PrayerLogNotifier.new,
    );
