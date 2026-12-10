import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/prefs.dart';

/// Ajustes dos lembretes. Todos começam desligados. Horários em minutos
/// desde a meia-noite.
class ReminderSettings {
  const ReminderSettings({
    this.rosaryOn = false,
    this.rosaryMinutes = 20 * 60,
    this.angelusOn = false,
    this.novenaOn = false,
    this.novenaMinutes = 20 * 60,
    this.novenaStartOn = false,
  });
  final bool rosaryOn;
  final int rosaryMinutes;
  final bool angelusOn;
  final bool novenaOn;
  final int novenaMinutes;
  final bool novenaStartOn;

  bool get anyOn => rosaryOn || angelusOn || novenaOn || novenaStartOn;
}

const _p = 'lembretes.';

class ReminderSettingsNotifier extends Notifier<ReminderSettings> {
  @override
  ReminderSettings build() {
    final sp = ref.watch(sharedPreferencesProvider);
    return ReminderSettings(
      rosaryOn: sp.getBool('${_p}terco') ?? false,
      rosaryMinutes: sp.getInt('${_p}terco.hora') ?? 20 * 60,
      angelusOn: sp.getBool('${_p}angelus') ?? false,
      novenaOn: sp.getBool('${_p}novena') ?? false,
      novenaMinutes: sp.getInt('${_p}novena.hora') ?? 20 * 60,
      novenaStartOn: sp.getBool('${_p}inicio_novena') ?? false,
    );
  }

  void _bool(String k, bool v) =>
      ref.read(sharedPreferencesProvider).setBool('$_p$k', v);
  void _int(String k, int v) =>
      ref.read(sharedPreferencesProvider).setInt('$_p$k', v);

  ReminderSettings _copy({
    bool? rosaryOn,
    int? rosaryMinutes,
    bool? angelusOn,
    bool? novenaOn,
    int? novenaMinutes,
    bool? novenaStartOn,
  }) => ReminderSettings(
    rosaryOn: rosaryOn ?? state.rosaryOn,
    rosaryMinutes: rosaryMinutes ?? state.rosaryMinutes,
    angelusOn: angelusOn ?? state.angelusOn,
    novenaOn: novenaOn ?? state.novenaOn,
    novenaMinutes: novenaMinutes ?? state.novenaMinutes,
    novenaStartOn: novenaStartOn ?? state.novenaStartOn,
  );

  void setRosary(bool v) {
    _bool('terco', v);
    state = _copy(rosaryOn: v);
  }

  void setRosaryMinutes(int m) {
    _int('terco.hora', m);
    state = _copy(rosaryMinutes: m);
  }

  void setAngelus(bool v) {
    _bool('angelus', v);
    state = _copy(angelusOn: v);
  }

  void setNovena(bool v) {
    _bool('novena', v);
    state = _copy(novenaOn: v);
  }

  void setNovenaMinutes(int m) {
    _int('novena.hora', m);
    state = _copy(novenaMinutes: m);
  }

  void setNovenaStart(bool v) {
    _bool('inicio_novena', v);
    state = _copy(novenaStartOn: v);
  }
}

final reminderSettingsProvider =
    NotifierProvider<ReminderSettingsNotifier, ReminderSettings>(
      ReminderSettingsNotifier.new,
    );
