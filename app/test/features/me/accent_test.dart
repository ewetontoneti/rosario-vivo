import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:rosario_vivo/core/theme/rv_theme.dart';
import 'package:rosario_vivo/features/me/display_settings.dart';
import 'package:rosario_vivo/features/supporter/supporter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_billing.dart';

double _contrast(Color a, Color b) {
  final la = a.computeLuminance(), lb = b.computeLuminance();
  final hi = la > lb ? la : lb, lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

Future<void> _openMe(WidgetTester t) async {
  await t.tap(find.text('Eu').last);
  await t.pumpAndSettle();
}

Color _primary(WidgetTester t) =>
    Theme.of(t.element(find.byType(Scaffold).first)).colorScheme.primary;

void main() {
  test('contrast', () {
    for (final a in AccentChoice.values) {
      for (final b in Brightness.values) {
        final p = accentPrimary(a, b);
        final on = b == Brightness.light
            ? Colors.white
            : const Color(0xFF10151C);
        expect(_contrast(on, p), greaterThanOrEqualTo(4.5), reason: '$a $b');
      }
    }
  });

  test('cor de destaque lê bem sobre o fundo e os cartões de cada tema', () {
    for (final c in AppThemeChoice.values) {
      for (final a in AccentChoice.values) {
        final s = rvTheme(c, accent: a).colorScheme;
        for (final bg in [
          s.surface,
          s.surfaceContainerLow,
          s.surfaceContainer,
        ]) {
          expect(
            _contrast(s.primary, bg),
            greaterThanOrEqualTo(4.5),
            reason: '$c $a $bg',
          );
        }
      }
    }
  });

  test('manto: cor real e contraste dos temas existentes', () {
    for (final c in AppThemeChoice.values) {
      final s = rvTheme(c).colorScheme;
      expect(_contrast(s.onPrimary, s.primary), greaterThanOrEqualTo(4.5));
    }
  });

  test('tema aplica a cor e o onPrimary com contraste', () {
    for (final c in AppThemeChoice.values) {
      for (final a in AccentChoice.values) {
        final s = rvTheme(c, accent: a).colorScheme;
        expect(_contrast(s.onPrimary, s.primary), greaterThanOrEqualTo(4.5));
      }
    }
    expect(
      rvTheme(
        AppThemeChoice.sepia,
        accent: AccentChoice.verde,
      ).colorScheme.primary,
      const Color(0xFF2E6B4F),
    );
    expect(
      rvTheme(
        AppThemeChoice.escuro,
        accent: AccentChoice.manto,
      ).colorScheme.primary,
      rvTheme(AppThemeChoice.escuro).colorScheme.primary,
    );
  });

  testWidgets('free_tap_opens_supporter', (t) async {
    await pumpApp(t);
    await _openMe(t);
    final rosa = find.text('Rosa');
    await t.ensureVisible(rosa);
    await t.pumpAndSettle();
    await t.tap(rosa);
    await t.pumpAndSettle();
    expect(find.text('Seja Apoiador'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('tela.cor'), isNull);
  });

  testWidgets('supporter_changes_accent', (t) async {
    await pumpApp(
      t,
      billing: FakeBilling(current: const Supporter(active: true)),
    );
    await _openMe(t);
    final verde = find.text('Verde');
    await t.ensureVisible(verde);
    await t.pumpAndSettle();
    await t.tap(verde);
    await t.pumpAndSettle();
    expect(_primary(t), const Color(0xFF2E6B4F));
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('tela.cor'), 'verde');
  });

  testWidgets('lapsed_falls_back', (t) async {
    await pumpApp(
      t,
      prefs: {'tela.cor': 'rosa'},
      billing: FakeBilling(
        current: Supporter(active: true, expiresAt: DateTime.utc(2020)),
      ),
    );
    expect(_primary(t), const Color(0xFF1F3A5F));
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('tela.cor'), 'rosa');
  });

  Color? dotColor(WidgetTester t, String n) =>
      ((t.widget(find.byKey(Key('accent-$n'))) as Container).decoration
              as BoxDecoration)
          .color;

  testWidgets('manto_swatch_is_real_theme_primary_in_dark', (t) async {
    await pumpApp(t, prefs: {'display.theme': 'escuro'});
    await _openMe(t);
    await t.ensureVisible(find.text('Padrão'));
    await t.pumpAndSettle();
    expect(
      dotColor(t, 'manto'),
      rvTheme(AppThemeChoice.escuro).colorScheme.primary,
    );
    expect(find.text('Azul-manto'), findsNothing);
  });

  testWidgets('free_tap_default_does_not_open_supporter', (t) async {
    await pumpApp(t);
    await _openMe(t);
    await t.ensureVisible(find.text('Padrão'));
    await t.pumpAndSettle();
    await t.tap(find.text('Padrão'));
    await t.pumpAndSettle();
    final loc = GoRouter.of(
      t.element(find.byType(Scaffold).first),
    ).state.uri.path;
    expect(loc, '/eu');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('tela.cor'), 'manto');
  });

  testWidgets('lapsed_sees_default_selected', (t) async {
    await pumpApp(
      t,
      prefs: {'tela.cor': 'rosa'},
      billing: FakeBilling(
        current: Supporter(active: true, expiresAt: DateTime.utc(2020)),
      ),
    );
    await _openMe(t);
    await t.ensureVisible(find.text('Padrão'));
    await t.pumpAndSettle();
    expect(
      find.descendant(
        of: find.byKey(const Key('accent-manto')),
        matching: find.byIcon(Icons.check),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const Key('accent-rosa')),
        matching: find.byIcon(Icons.check),
      ),
      findsNothing,
    );
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('tela.cor'), 'rosa');
  });
}
