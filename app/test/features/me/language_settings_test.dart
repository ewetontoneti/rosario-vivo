import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/me/me_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fixed_clock.dart';

final _list = find.descendant(
  of: find.byType(MeScreen),
  matching: find.byType(ListView),
);

Future<void> _openMe(WidgetTester t, String tab) async {
  await t.tap(find.text(tab).last);
  await t.pumpAndSettle();
}

/// Rola a aba Eu até o item ficar acima da barra de baixo.
Future<void> _reveal(WidgetTester t, String item) async {
  await t.fling(_list, const Offset(0, 3000), 3000);
  await t.pumpAndSettle();
  await t.scrollUntilVisible(find.text(item), 200);
  await t.ensureVisible(find.text(item));
  await t.pumpAndSettle();
}

Future<void> _pick(WidgetTester t, String item, String option) async {
  await _reveal(t, item);
  await t.tap(find.text(item));
  await t.pumpAndSettle();
  await t.tap(find.text(option).last);
  await t.pumpAndSettle();
}

void main() {
  testWidgets('escolher Español troca o app na hora e Automático volta', (
    t,
  ) async {
    await pumpApp(t);
    expect(find.text('Hoje'), findsWidgets);
    await _openMe(t, 'Eu');
    await _pick(t, 'Idioma', 'Español');
    expect(find.text('Hoy'), findsWidgets);
    expect(find.text('Hoje'), findsNothing);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('pref.language'), 'es');
    await _pick(t, 'Idioma', 'Automático (idioma del teléfono)');
    expect(find.text('Hoje'), findsWidgets);
    expect(prefs.getString('pref.language'), isNull);
  });

  testWidgets('país AR mostra Luján em 8/5', (t) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2026, 5, 8, 10)),
      prefs: {'pref.language': 'es'},
    );
    expect(find.textContaining('Luján'), findsNothing);
    await _openMe(t, 'Yo');
    await _pick(t, 'País del calendario', 'Argentina');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('pref.calendarCountry'), 'AR');
    await _openMe(t, 'Hoy');
    expect(find.textContaining('Luján'), findsWidgets);
  });

  testWidgets('lista de países em ordem alfabética do idioma', (t) async {
    await pumpApp(t);
    await _openMe(t, 'Eu');
    await _reveal(t, 'País do calendário');
    await t.tap(find.text('País do calendário'));
    await t.pumpAndSettle();
    expect(find.text('Automático'), findsWidgets);
    expect(find.text('Brasil'), findsWidgets);
    double y(String s) => t.getTopLeft(find.text(s).first).dy;
    expect(y('Argentina'), lessThan(y('Bolívia')));
    expect(y('Bolívia'), lessThan(y('Chile')));
    await t.scrollUntilVisible(
      find.text('Calendário Romano Geral'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Calendário Romano Geral'), findsOneWidget);
  });

  test('a escolha fica guardada e o automático segue o celular', () async {
    final o = await testOverrides(prefs: {'pref.language': 'es'});
    final c = ProviderContainer(overrides: o);
    addTearDown(c.dispose);
    expect(c.read(appLanguageProvider), AppLanguage.es);
    expect(c.read(localeChoicesProvider).language, AppLanguage.es);
    await c.read(localeChoicesProvider).setCalendar('AR');
    expect(c.read(calendarCountryProvider), 'AR');
    // Reabrir o app: novo container com as mesmas preferências.
    final c2 = ProviderContainer(overrides: o);
    addTearDown(c2.dispose);
    expect(c2.read(calendarCountryProvider), 'AR');
    await c2.read(localeChoicesProvider).setLanguage(null);
    await c2.read(localeChoicesProvider).setCalendar(null);
    expect(c2.read(appLanguageProvider), AppLanguage.pt); // celular pt_BR
    expect(c2.read(calendarCountryProvider), 'BR');
  });
}
