import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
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

  test('tema aplica a cor e o onPrimary com contraste', () {
    for (final c in AppThemeChoice.values) {
      for (final a in AccentChoice.values) {
        final s = rvTheme(c, accent: a).colorScheme;
        expect(_contrast(s.onPrimary, s.primary), greaterThanOrEqualTo(4.5));
      }
    }
    expect(
      rvTheme(AppThemeChoice.sepia, accent: AccentChoice.verde)
          .colorScheme
          .primary,
      const Color(0xFF2E6B4F),
    );
    expect(
      rvTheme(AppThemeChoice.escuro, accent: AccentChoice.manto)
          .colorScheme
          .primary,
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
}
