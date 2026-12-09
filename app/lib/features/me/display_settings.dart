import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/prefs.dart';

enum AppThemeChoice { claro, escuro, sepia }

/// Tamanho da letra e tema escolhidos.
class DisplaySettings {
  const DisplaySettings({
    this.textScale = 1.0,
    this.theme = AppThemeChoice.claro,
  });
  final double textScale;
  final AppThemeChoice theme;

  static const minScale = 0.9;
  static const maxScale = 2.0;
}

abstract final class _Keys {
  static const scale = 'display.textScale';
  static const theme = 'display.theme';
}

/// Escala válida: entre 0,9 e 2,0, em passos de 0,1.
double _clampScale(double v) =>
    (v.clamp(DisplaySettings.minScale, DisplaySettings.maxScale) * 10).round() /
    10;

class DisplaySettingsNotifier extends Notifier<DisplaySettings> {
  @override
  DisplaySettings build() {
    final p = ref.watch(sharedPreferencesProvider);
    final name = p.getString(_Keys.theme);
    return DisplaySettings(
      textScale: _clampScale(p.getDouble(_Keys.scale) ?? 1.0),
      theme:
          AppThemeChoice.values.where((v) => v.name == name).firstOrNull ??
          AppThemeChoice.claro,
    );
  }

  void setTextScale(double v) {
    final s = _clampScale(v);
    state = DisplaySettings(textScale: s, theme: state.theme);
    ref.read(sharedPreferencesProvider).setDouble(_Keys.scale, s);
  }

  void setTheme(AppThemeChoice t) {
    state = DisplaySettings(textScale: state.textScale, theme: t);
    ref.read(sharedPreferencesProvider).setString(_Keys.theme, t.name);
  }
}

final displaySettingsProvider =
    NotifierProvider<DisplaySettingsNotifier, DisplaySettings>(
      DisplaySettingsNotifier.new,
    );
