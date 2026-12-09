import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/prefs.dart';
import 'rosary_script.dart';

/// Terço em andamento. Guarda as opções com que começou (mudar os ajustes
/// no meio não mexe na lista de passos).
class RosarySession {
  RosarySession({
    required this.kind,
    required this.set,
    required this.options,
    this.index = 0,
  }) : steps = buildRosary(kind, set, options);

  final RosaryKind kind;
  final MysterySet set;
  final RosaryOptions options;
  final int index;
  final List<RosaryStep> steps;

  bool get finished => index >= steps.length;
  RosaryStep? get current => finished ? null : steps[index];

  RosarySession at(int i) =>
      RosarySession(kind: kind, set: set, options: options, index: i);

  Map<String, Object> toJson() => {
    'kind': kind.name,
    'set': set.name,
    'options': options.toJson(),
    'index': index,
  };

  /// Null se o JSON gravado estiver estragado.
  static RosarySession? tryFromJson(String? raw) {
    if (raw == null) return null;
    try {
      final j = jsonDecode(raw) as Map<String, dynamic>;
      final kind = RosaryKind.values.byName(j['kind'] as String);
      final set = MysterySet.values.byName(j['set'] as String);
      final options = RosaryOptions.fromJson(
        j['options'] as Map<String, dynamic>,
      );
      final s = RosarySession(kind: kind, set: set, options: options);
      final i = j['index'] as int;
      return s.at(i.clamp(0, s.steps.length));
    } catch (_) {
      return null;
    }
  }
}

const _sessionKey = 'terco.sessao';
const _optionsKey = 'terco.opcoes';

class RosarySessionNotifier extends Notifier<RosarySession?> {
  @override
  RosarySession? build() => RosarySession.tryFromJson(
    ref.watch(sharedPreferencesProvider).getString(_sessionKey),
  );

  void _save(RosarySession? s) {
    state = s;
    final p = ref.read(sharedPreferencesProvider);
    if (s == null) {
      p.remove(_sessionKey);
    } else {
      p.setString(_sessionKey, jsonEncode(s.toJson()));
    }
  }

  void start(RosaryKind kind, MysterySet set) => _save(
    RosarySession(
      kind: kind,
      set: set,
      options: ref.read(rosaryOptionsProvider),
    ),
  );

  void next() {
    final s = state;
    if (s == null || s.finished) return;
    _save(s.at(s.index + 1));
  }

  void previous() {
    final s = state;
    if (s == null || s.index == 0) return;
    _save(s.at(s.index - 1));
  }

  void restart() {
    final s = state;
    if (s != null) _save(s.at(0));
  }

  void clear() => _save(null);
}

final rosarySessionProvider =
    NotifierProvider<RosarySessionNotifier, RosarySession?>(
      RosarySessionNotifier.new,
    );

class RosaryOptionsNotifier extends Notifier<RosaryOptions> {
  @override
  RosaryOptions build() {
    final raw = ref.watch(sharedPreferencesProvider).getString(_optionsKey);
    if (raw == null) return const RosaryOptions();
    try {
      return RosaryOptions.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return const RosaryOptions();
    }
  }

  void set(RosaryOptions o) {
    state = o;
    ref
        .read(sharedPreferencesProvider)
        .setString(_optionsKey, jsonEncode(o.toJson()));
  }
}

final rosaryOptionsProvider =
    NotifierProvider<RosaryOptionsNotifier, RosaryOptions>(
      RosaryOptionsNotifier.new,
    );
