import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/theme/rv_theme.dart';
import 'package:rosario_vivo/features/me/display_settings.dart';

import '../helpers/contrast.dart';

void main() {
  test('tema sépia tem fundo creme e texto escuro com contraste >= 7', () {
    final t = rvTheme(AppThemeChoice.sepia);
    expect(t.colorScheme.surface, const Color(0xFFF4ECD8));
    expect(
      contrast(t.colorScheme.onSurface, t.colorScheme.surface),
      greaterThanOrEqualTo(7),
    );
  });

  test('claro e escuro: texto com contraste >= 7', () {
    for (final c in [AppThemeChoice.claro, AppThemeChoice.escuro]) {
      final s = rvTheme(c).colorScheme;
      expect(contrast(s.onSurface, s.surface), greaterThanOrEqualTo(7));
    }
    expect(rvTheme(AppThemeChoice.escuro).brightness, Brightness.dark);
    expect(
      rvTheme(AppThemeChoice.claro).colorScheme.surface,
      const Color(0xFFFBF6EE),
    );
  });

  test('letras pequenas respeitam os mínimos', () {
    final x = rvTheme(AppThemeChoice.claro).textTheme;
    expect(x.titleSmall!.fontSize, 16);
    expect(x.bodyMedium!.fontSize, 16);
    expect(x.bodySmall!.fontSize, 15);
    expect(x.labelMedium!.fontSize, 14);
    expect(x.labelSmall!.fontSize, 13);
  });
}
