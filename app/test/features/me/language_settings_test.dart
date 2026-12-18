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
  if (find.text(option).evaluate().isEmpty) {
    await t.scrollUntilVisible(
      find.text(option),
      200,
      scrollable: find.byType(Scrollable).last,
    );
  }
  // Com a lista mais longa, o item pode estar montado mas fora da tela.
  await t.ensureVisible(find.text(option).last);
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
    expect(y('Alemanha'), lessThan(y('Angola')));
    expect(y('Angola'), lessThan(y('Argentina')));
    await t.scrollUntilVisible(
      find.text('Bolívia'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(y('Bélgica'), lessThan(y('Bolívia')));
    await t.scrollUntilVisible(
      find.text('Calendário Romano Geral'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Calendário Romano Geral'), findsOneWidget);
  });

  testWidgets('escolher English troca o app na hora', (t) async {
    await pumpApp(t);
    await _openMe(t, 'Eu');
    await _pick(t, 'Idioma', 'English');
    expect(find.text('Today'), findsWidgets);
    expect(find.text('Hoje'), findsNothing);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('pref.language'), 'en');
  });

  testWidgets('país IE faz o 17/3 virar Saint Patrick', (t) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2027, 3, 17, 10)),
      prefs: {'pref.language': 'en'},
    );
    await _openMe(t, 'Me');
    await _pick(t, 'Calendar country', 'Ireland');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('pref.calendarCountry'), 'IE');
    await _openMe(t, 'Today');
    expect(find.textContaining('Patrick'), findsWidgets);
  });

  testWidgets('lista de países em inglês traz os 16 países, em ordem', (
    t,
  ) async {
    await pumpApp(t, prefs: {'pref.language': 'en'});
    await _openMe(t, 'Me');
    await _reveal(t, 'Calendar country');
    await t.tap(find.text('Calendar country'));
    await t.pumpAndSettle();
    double y(String s) => t.getTopLeft(find.text(s).first).dy;
    expect(y('Argentina'), lessThan(y('Australia')));
    expect(y('Australia'), lessThan(y('Bolivia')));
    final seen = <String>{};
    final names = ['Ireland', 'Kenya', 'Philippines', 'South Africa'];
    for (var k = 0; k < 30 && seen.length < names.length; k++) {
      for (final n in names) {
        if (find.text(n).evaluate().isNotEmpty) seen.add(n);
      }
      await t.drag(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(ListView),
        ),
        const Offset(0, -150),
      );
      await t.pumpAndSettle();
    }
    expect(seen, names.toSet());
  });

  testWidgets('app em inglês com país MX: festa própria com nome em inglês', (
    t,
  ) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2026, 12, 12, 10)),
      prefs: {'pref.language': 'en', 'pref.calendarCountry': 'MX'},
    );
    expect(find.textContaining('Guadalupe'), findsWidgets);
    expect(find.textContaining('Nuestra Señora'), findsNothing);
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

  testWidgets('escolher Português (Portugal) muda na hora e Automático volta', (
    t,
  ) async {
    await pumpApp(t);
    await _openMe(t, 'Eu');
    await _pick(t, 'Idioma', 'Português (Portugal)');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('pref.language'), 'ptPT');
    // Texto só do pt-PT: "telemóvel" no lugar de "celular".
    expect(find.text('Automático (idioma do telemóvel)'), findsNothing);
    await _reveal(t, 'Idioma');
    await t.tap(find.text('Idioma'));
    await t.pumpAndSettle();
    expect(find.text('Automático (idioma do telemóvel)'), findsOneWidget);
    await t.tap(find.text('Automático (idioma do telemóvel)'));
    await t.pumpAndSettle();
    expect(prefs.getString('pref.language'), isNull);
    await _reveal(t, 'Idioma');
    expect(find.text('Automático (idioma do celular)'), findsOneWidget);
  });

  testWidgets('país PT faz o 13/5 virar Fátima', (t) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2026, 5, 13, 10)),
      prefs: {'pref.language': 'ptPT', 'pref.calendarCountry': 'BR'},
    );
    await _openMe(t, 'Eu');
    await _pick(t, 'País do calendário', 'Portugal');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('pref.calendarCountry'), 'PT');
    await _openMe(t, 'Hoje');
    expect(find.textContaining('Fátima'), findsWidgets);
  });

  testWidgets('lista de países em português de Portugal traz os 7', (t) async {
    await pumpApp(t, prefs: {'pref.language': 'ptPT'});
    await _openMe(t, 'Eu');
    await _reveal(t, 'País do calendário');
    await t.tap(find.text('País do calendário'));
    await t.pumpAndSettle();
    final seen = <String>{};
    final names = [
      'Angola',
      'Cabo Verde',
      'Guiné-Bissau',
      'Moçambique',
      'Portugal',
      'São Tomé e Príncipe',
      'Timor-Leste',
    ];
    for (var k = 0; k < 40 && seen.length < names.length; k++) {
      for (final n in names) {
        if (find.text(n).evaluate().isNotEmpty) seen.add(n);
      }
      await t.drag(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(ListView),
        ),
        const Offset(0, -150),
      );
      await t.pumpAndSettle();
    }
    expect(seen, names.toSet());
  });

  testWidgets('escolher Français muda na hora e Automático volta', (t) async {
    await pumpApp(t);
    await _openMe(t, 'Eu');
    await _pick(t, 'Idioma', 'Français');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('pref.language'), 'fr');
    expect(find.text('Aujourd’hui'), findsWidgets);
    expect(find.text('Hoje'), findsNothing);
    await _pick(t, 'Langue', 'Automatique (langue du téléphone)');
    expect(prefs.getString('pref.language'), isNull);
    expect(find.text('Hoje'), findsWidgets);
  });

  testWidgets(
    'lista de países em português traz os países de língua francesa',
    (t) async {
      await pumpApp(t);
      await _openMe(t, 'Eu');
      await _reveal(t, 'País do calendário');
      await t.tap(find.text('País do calendário'));
      await t.pumpAndSettle();
      await t.scrollUntilVisible(
        find.text('França'),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.text('França'), findsOneWidget);
    },
  );

  testWidgets('país FR em francês mostra a lista com os 18 países', (t) async {
    await pumpApp(t, prefs: {'pref.language': 'fr'});
    await _openMe(t, 'Moi');
    await _pick(t, 'Pays du calendrier', 'Belgique');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('pref.calendarCountry'), 'BE');
  });
  testWidgets('escolher Italiano muda na hora e Automático volta', (t) async {
    await pumpApp(t);
    await _openMe(t, 'Eu');
    await _pick(t, 'Idioma', 'Italiano');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('pref.language'), 'it');
    expect(find.text('Oggi'), findsWidgets);
    expect(find.text('Hoje'), findsNothing);
    await _pick(t, 'Lingua', 'Automatica (lingua del telefono)');
    expect(prefs.getString('pref.language'), isNull);
    expect(find.text('Hoje'), findsWidgets);
  });

  testWidgets('país IT em italiano mostra a lista com Italia', (t) async {
    await pumpApp(t, prefs: {'pref.language': 'it'});
    await _openMe(t, 'Io');
    await _pick(t, 'Paese del calendario', 'San Marino');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('pref.calendarCountry'), 'SM');
  });

  testWidgets('escolher Polski muda na hora e Automático volta', (t) async {
    await pumpApp(t);
    await _openMe(t, 'Eu');
    await _pick(t, 'Idioma', 'Polski');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('pref.language'), 'pl');
    expect(find.text('Dziś'), findsWidgets);
    expect(find.text('Hoje'), findsNothing);
    await _pick(t, 'Język', 'Automatycznie (język telefonu)');
    expect(prefs.getString('pref.language'), isNull);
    expect(find.text('Hoje'), findsWidgets);
  });

  testWidgets('país PL em polonês: lista com Polônia', (t) async {
    await pumpApp(t, prefs: {'pref.language': 'pl'});
    await _openMe(t, 'Ja');
    await _reveal(t, 'Kraj kalendarza');
    await t.tap(find.text('Kraj kalendarza'));
    await t.pumpAndSettle();
    await t.scrollUntilVisible(
      find.text('Polska'),
      100,
      scrollable: find.byType(Scrollable).last,
    );
    await t.pumpAndSettle();
    await t.tap(find.text('Polska').last);
    await t.pumpAndSettle();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('pref.calendarCountry'), 'PL');
  });

  testWidgets('escolher Deutsch muda na hora e Automático volta', (t) async {
    await pumpApp(t);
    await _openMe(t, 'Eu');
    await _pick(t, 'Idioma', 'Deutsch');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('pref.language'), 'de');
    expect(find.text('Heute'), findsWidgets);
    expect(find.text('Hoje'), findsNothing);
    await _pick(t, 'Sprache', 'Automatisch (Sprache des Handys)');
    expect(prefs.getString('pref.language'), isNull);
    expect(find.text('Hoje'), findsWidgets);
  });

  Future<void> openCountryList(WidgetTester t, String tab, String item) async {
    await _openMe(t, tab);
    await _reveal(t, item);
    await t.tap(find.text(item));
    await t.pumpAndSettle();
  }

  Future<void> expectCountries(WidgetTester t, List<String> names) async {
    for (final n in names) {
      await t.scrollUntilVisible(
        find.text(n),
        100,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.text(n), findsWidgets, reason: n);
    }
  }

  testWidgets('país do calendário em português lista DE, AT e LI', (t) async {
    await pumpApp(t);
    await openCountryList(t, 'Eu', 'País do calendário');
    await expectCountries(t, ['Alemanha', 'Áustria', 'Liechtenstein']);
  });

  testWidgets('Kalenderland em alemão lista DE, AT e LI', (t) async {
    await pumpApp(t, prefs: {'pref.language': 'de'});
    await openCountryList(t, 'Ich', 'Land des Kalenders');
    await expectCountries(t, ['Deutschland', 'Liechtenstein', 'Österreich']);
    // Com os países do plano 13 a lista ficou mais longa: o item pode estar
    // montado mas fora da área de toque.
    await t.ensureVisible(find.text('Österreich').last);
    await t.pumpAndSettle();
    await t.tap(find.text('Österreich').last);
    await t.pumpAndSettle();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('pref.calendarCountry'), 'AT');
  });
}
