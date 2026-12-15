import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/prefs.dart';

enum AppThemeChoice { claro, escuro, sepia }

/// Cor de destaque (extra do Apoiador). `manto` é a cor de sempre do tema.
enum AccentChoice { manto, rosa, verde, dourado }

/// Cor do `primary` de cada destaque, na coluna do brilho do tema. Para
/// `manto` (o padrão) é só a referência de projeto: a cor aplicada e mostrada
/// é a do próprio tema (veja `rvTheme`).
Color accentPrimary(AccentChoice a, Brightness b) {
  final light = b == Brightness.light;
  return Color(switch (a) {
    AccentChoice.manto => light ? 0xFF1F3A5F : 0xFF9DB8DC,
    AccentChoice.rosa => light ? 0xFF9C3752 : 0xFFE79AAB,
    AccentChoice.verde => light ? 0xFF2E6B4F : 0xFF8CC9A8,
    AccentChoice.dourado => light ? 0xFF7A5C14 : 0xFFD4A64A,
  });
}

/// Tamanho da letra e tema escolhidos.
class DisplaySettings {
  const DisplaySettings({
    this.textScale = 1.0,
    this.theme = AppThemeChoice.claro,
    this.accent = AccentChoice.manto,
  });
  final double textScale;
  final AppThemeChoice theme;

  /// Escolhida (guardada mesmo se o Apoiador vencer).
  final AccentChoice accent;

  static const minScale = 0.9;
  static const maxScale = 2.0;
}

abstract final class _Keys {
  static const scale = 'display.textScale';
  static const theme = 'display.theme';
  static const accent = 'tela.cor';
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
      accent:
          AccentChoice.values
              .where((v) => v.name == p.getString(_Keys.accent))
              .firstOrNull ??
          AccentChoice.manto,
    );
  }

  void setTextScale(double v) {
    final s = _clampScale(v);
    state = DisplaySettings(
      textScale: s,
      theme: state.theme,
      accent: state.accent,
    );
    ref.read(sharedPreferencesProvider).setDouble(_Keys.scale, s);
  }

  void setTheme(AppThemeChoice t) {
    state = DisplaySettings(
      textScale: state.textScale,
      theme: t,
      accent: state.accent,
    );
    ref.read(sharedPreferencesProvider).setString(_Keys.theme, t.name);
  }

  void setAccent(AccentChoice a) {
    state = DisplaySettings(
      textScale: state.textScale,
      theme: state.theme,
      accent: a,
    );
    ref.read(sharedPreferencesProvider).setString(_Keys.accent, a.name);
  }
}

final displaySettingsProvider =
    NotifierProvider<DisplaySettingsNotifier, DisplaySettings>(
      DisplaySettingsNotifier.new,
    );
