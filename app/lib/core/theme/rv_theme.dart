import 'package:flutter/material.dart';

import '../../features/me/display_settings.dart';
import 'rv_colors.dart';

const kBodyFont = 'Atkinson';
const kTitleFont = 'Bricolage';

TextTheme _textTheme(TextTheme base) {
  TextStyle? title(TextStyle? s, double weight) => s?.copyWith(
    fontFamily: kTitleFont,
    fontVariations: [FontVariation.weight(weight)],
  );
  final body = base.apply(fontFamily: kBodyFont);
  return body.copyWith(
    displayLarge: title(body.displayLarge, 800),
    displayMedium: title(body.displayMedium, 800),
    displaySmall: title(body.displaySmall, 800),
    headlineLarge: title(body.headlineLarge, 700),
    headlineMedium: title(body.headlineMedium, 700),
    headlineSmall: title(body.headlineSmall, 700),
    titleLarge: title(body.titleLarge, 700),
    titleMedium: title(body.titleMedium, 600),
    // Público 40+: nada de letra miúda em subtítulos, rótulos e avisos.
    titleSmall: body.titleSmall?.copyWith(fontSize: 16),
    bodyMedium: body.bodyMedium?.copyWith(fontSize: 16),
    bodySmall: body.bodySmall?.copyWith(fontSize: 15),
    labelMedium: body.labelMedium?.copyWith(fontSize: 14),
    labelSmall: body.labelSmall?.copyWith(fontSize: 13),
  );
}

/// Devolve [t] com as letras pequenas no tamanho padrão do Material.
/// Para janelas prontas do Flutter de altura fixa (o relógio de escolher
/// horário), que estouram com as letras maiores do Rosário Vivo.
ThemeData withDefaultSmallText(ThemeData t) {
  final x = t.textTheme;
  return t.copyWith(
    textTheme: x.copyWith(
      titleSmall: x.titleSmall?.copyWith(fontSize: 14),
      bodyMedium: x.bodyMedium?.copyWith(fontSize: 14),
      bodySmall: x.bodySmall?.copyWith(fontSize: 12),
      labelMedium: x.labelMedium?.copyWith(fontSize: 12),
      labelSmall: x.labelSmall?.copyWith(fontSize: 11),
    ),
  );
}

/// Sem clique nem vibração em nenhum controle: o app é usado dentro da igreja.
const _silent = ButtonStyle(enableFeedback: false);

ThemeData _theme(ColorScheme scheme) {
  final base = ThemeData(colorScheme: scheme, useMaterial3: true);
  final text = _textTheme(base.textTheme);
  return base.copyWith(
    // Barra de baixo: rótulos com a cor do texto (nada de cinza fraco) e o
    // item atual em negrito.
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: scheme.surfaceContainer,
      indicatorColor: scheme.primaryContainer,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => text.labelMedium?.copyWith(
          color: scheme.onSurface,
          fontWeight: states.contains(WidgetState.selected)
              ? FontWeight.w700
              : FontWeight.w500,
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected)
              ? scheme.onPrimaryContainer
              : scheme.onSurface,
        ),
      ),
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: scheme.primary,
      linearTrackColor: scheme.surfaceContainerHighest,
    ),
    cardTheme: CardThemeData(
      color: scheme.surfaceContainerLow,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    textTheme: text,
    scaffoldBackgroundColor: scheme.surface,
    splashFactory: NoSplash.splashFactory,
    tooltipTheme: const TooltipThemeData(enableFeedback: false),
    listTileTheme: const ListTileThemeData(enableFeedback: false),
    popupMenuTheme: const PopupMenuThemeData(enableFeedback: false),
    iconButtonTheme: const IconButtonThemeData(style: _silent),
    filledButtonTheme: const FilledButtonThemeData(style: _silent),
    outlinedButtonTheme: const OutlinedButtonThemeData(style: _silent),
    textButtonTheme: const TextButtonThemeData(style: _silent),
    elevatedButtonTheme: const ElevatedButtonThemeData(style: _silent),
  );
}

/// Tema com a cor de destaque. `manto` deixa o tema como ele é; as outras
/// trocam só o `primary` e o `onPrimary` (contraste 4,5:1 garantido).
ThemeData rvTheme(
  AppThemeChoice c, {
  AccentChoice accent = AccentChoice.manto,
}) {
  final base = _baseTheme(c);
  if (accent == AccentChoice.manto) return base;
  final dark = c == AppThemeChoice.escuro;
  return _theme(
    base.colorScheme.copyWith(
      primary: accentPrimary(
        accent,
        dark ? Brightness.dark : Brightness.light,
      ),
      onPrimary: dark ? const Color(0xFF10151C) : Colors.white,
    ),
  );
}

ThemeData _baseTheme(AppThemeChoice c) => switch (c) {
  AppThemeChoice.claro => _theme(
    ColorScheme.fromSeed(
      seedColor: RvColors.azulManto,
      brightness: Brightness.light,
    ).copyWith(
      primary: RvColors.azulManto,
      onPrimary: Colors.white,
      secondary: RvColors.rosa,
      onSecondary: Colors.white,
      tertiary: RvColors.dourado,
      onTertiary: RvColors.tinta,
      surface: RvColors.creme,
      onSurface: RvColors.tinta,
      onSurfaceVariant: const Color(0xFF3E4A5C),
      surfaceContainerLow: const Color(0xFFF3ECDF),
      surfaceContainer: const Color(0xFFEDE4D3),
      surfaceContainerHigh: const Color(0xFFE7DCC8),
      primaryContainer: const Color(0xFFD6E2F2),
      onPrimaryContainer: RvColors.tinta,
    ),
  ),
  AppThemeChoice.escuro => _theme(
    ColorScheme.fromSeed(
      seedColor: RvColors.azulManto,
      brightness: Brightness.dark,
    ).copyWith(
      primary: RvColors.dourado,
      onPrimary: RvColors.noite,
      secondary: const Color(0xFFE79AAB),
      onSecondary: RvColors.noite,
      tertiary: RvColors.dourado,
      onTertiary: RvColors.noite,
      surface: RvColors.noite,
      onSurface: RvColors.creme,
      onSurfaceVariant: const Color(0xFFCBD3DF),
      surfaceContainerLow: const Color(0xFF172438),
      surfaceContainer: const Color(0xFF1B2A40),
      surfaceContainerHigh: const Color(0xFF223450),
      primaryContainer: RvColors.azulManto,
      onPrimaryContainer: RvColors.creme,
    ),
  ),
  AppThemeChoice.sepia => _theme(
    ColorScheme.fromSeed(
      seedColor: RvColors.dourado,
      brightness: Brightness.light,
    ).copyWith(
      primary: const Color(0xFF6B4E1E),
      onPrimary: Colors.white,
      secondary: RvColors.rosa,
      onSecondary: Colors.white,
      surface: RvColors.sepia,
      onSurface: RvColors.sepiaTinta,
      onSurfaceVariant: const Color(0xFF5A4A35),
      surfaceContainerLow: const Color(0xFFEDE3CB),
      surfaceContainer: const Color(0xFFE8DCC0),
      surfaceContainerHigh: const Color(0xFFE2D4B5),
      primaryContainer: const Color(0xFFE8D3A8),
      onPrimaryContainer: RvColors.sepiaTinta,
    ),
  ),
};
