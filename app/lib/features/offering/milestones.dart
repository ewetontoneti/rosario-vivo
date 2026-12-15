import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/prefs.dart';
import '../life_plan/prayer_log.dart';

/// O registro do Plano de Vida: dia 'AAAA-MM-DD' -> o que foi rezado.
typedef PrayerLog = Map<String, Set<PrayerKind>>;

/// Conquistas que o app comemora, uma única vez cada.
enum Milestone { days7, days30, rosaries100 }

/// Dias distintos com terço rezado. O registro não guarda quantos terços
/// houve num mesmo dia, então "100 terços" conta dias com terço.
int _tercoDays(PrayerLog log) =>
    log.values.where((k) => k.contains(PrayerKind.terco)).length;

bool _earned(Milestone m, PrayerLog log) {
  final n = _tercoDays(log);
  return switch (m) {
    Milestone.days7 => n >= 7,
    Milestone.days30 => n >= 30,
    Milestone.rosaries100 => n >= 100,
  };
}

/// Todas as conquistas já alcançadas.
Set<Milestone> earnedMilestones(PrayerLog log) => {
  for (final m in Milestone.values)
    if (_earned(m, log)) m,
};

/// A maior conquista alcançada que ainda não foi mostrada, ou null.
Milestone? newMilestone(PrayerLog log, Set<Milestone> shown) {
  for (final m in Milestone.values.reversed) {
    if (!shown.contains(m) && _earned(m, log)) return m;
  }
  return null;
}

const _key = 'oferta.marcos';

/// Quais conquistas já foram mostradas (só no aparelho).
class MilestoneStore {
  MilestoneStore(this._ref);
  final Ref _ref;

  Set<Milestone> shown() {
    final raw = _ref.read(sharedPreferencesProvider).getStringList(_key);
    return {
      for (final n in raw ?? const <String>[])
        ...Milestone.values.where((m) => m.name == n),
    };
  }

  /// Marca como mostradas [ms] (a conquista e as menores já alcançadas).
  Future<void> markShown(Set<Milestone> ms) =>
      _ref.read(sharedPreferencesProvider).setStringList(_key, [
        for (final m in {...shown(), ...ms}) m.name,
      ]);
}

final milestoneStoreProvider = Provider<MilestoneStore>(MilestoneStore.new);
