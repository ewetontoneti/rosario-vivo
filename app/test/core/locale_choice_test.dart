import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/core/prefs.dart';
import 'package:shared_preferences/shared_preferences.dart';

(AppLanguage, String) choose(
  Locale device, {
  AppLanguage? lang,
  String? country,
}) {
  final l = resolveLanguage(device: device, manual: lang);
  return (l, resolveCalendarCountry(lang: l, device: device, manual: country));
}

void main() {
  group('migração da 1.2.0', migrationTests);
  test('es_MX vira espanhol e México', () {
    expect(choose(const Locale('es', 'MX')), (AppLanguage.es, 'MX'));
  });
  test('es_419 vira espanhol e calendário romano', () {
    expect(choose(const Locale('es', '419')), (AppLanguage.es, 'ROMANO'));
  });
  test('es sem região vira espanhol e calendário romano', () {
    expect(choose(const Locale('es')), (AppLanguage.es, 'ROMANO'));
  });
  test('es de país fora da lista vira calendário romano', () {
    expect(choose(const Locale('es', 'DE')), (AppLanguage.es, 'ROMANO'));
  });
  test('en_US vira inglês e Estados Unidos', () {
    expect(choose(const Locale('en', 'US')), (AppLanguage.en, 'US'));
  });
  test('es_US continua espanhol e Estados Unidos', () {
    expect(choose(const Locale('es', 'US')), (AppLanguage.es, 'US'));
  });
  test('en_PH vira inglês e Filipinas', () {
    expect(choose(const Locale('en', 'PH')), (AppLanguage.en, 'PH'));
  });
  test('en_DE vira inglês e calendário romano', () {
    expect(choose(const Locale('en', 'DE')), (AppLanguage.en, 'ROMANO'));
  });
  test('en sem região vira inglês e calendário romano', () {
    expect(choose(const Locale('en')), (AppLanguage.en, 'ROMANO'));
  });
  test('língua sem suporte vira inglês e calendário romano', () {
    expect(choose(const Locale('de', 'DE')), (AppLanguage.en, 'ROMANO'));
  });
  test('fil_PH vira inglês e Filipinas', () {
    expect(choose(const Locale('fil', 'PH')), (AppLanguage.en, 'PH'));
  });
  test('pt_US continua português e Brasil', () {
    expect(choose(const Locale('pt', 'US')), (AppLanguage.pt, 'BR'));
  });
  test('escolha manual de inglês num pt_BR dá calendário romano', () {
    expect(choose(const Locale('pt', 'BR'), lang: AppLanguage.en), (
      AppLanguage.en,
      'ROMANO',
    ));
  });
  test('ca_ES vira espanhol e Espanha', () {
    expect(choose(const Locale('ca', 'ES')), (AppLanguage.es, 'ES'));
  });
  test('en_GB vira inglês e Reino Unido', () {
    expect(choose(const Locale('en', 'GB')), (AppLanguage.en, 'GB'));
  });
  test('portuguese_anywhere_keeps_brazil', () {
    for (final c in ['BR', 'PT', 'US']) {
      expect(choose(Locale('pt', c)), (AppLanguage.pt, 'BR'), reason: c);
    }
  });
  test('escolha manual de português num es_MX dá Brasil', () {
    expect(choose(const Locale('es', 'MX'), lang: AppLanguage.pt), (
      AppLanguage.pt,
      'BR',
    ));
  });
  test('escolha manual de país AR num es_MX dá Argentina', () {
    expect(choose(const Locale('es', 'MX'), country: 'AR'), (
      AppLanguage.es,
      'AR',
    ));
  });
  test('país manual inválido é ignorado', () {
    expect(choose(const Locale('es', 'MX'), country: 'XX'), (
      AppLanguage.es,
      'MX',
    ));
  });

  test('dateLocale', () {
    expect(dateLocale(AppLanguage.pt), 'pt_BR');
    expect(dateLocale(AppLanguage.es), 'es');
    expect(dateLocale(AppLanguage.en), 'en');
  });

  group('provedores', () {
    Future<ProviderContainer> make(
      Locale device,
      Map<String, Object> prefs,
    ) async {
      SharedPreferences.setMockInitialValues(prefs);
      final sp = await SharedPreferences.getInstance();
      final c = ProviderContainer(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(sp),
          deviceLocaleProvider.overrideWithValue(device),
        ],
      );
      addTearDown(c.dispose);
      return c;
    }

    test('automático segue o celular', () async {
      final c = await make(const Locale('es', 'CO'), {});
      expect(c.read(appLanguageProvider), AppLanguage.es);
      expect(c.read(calendarCountryProvider), 'CO');
    });

    test('preferências gravadas vencem o celular', () async {
      final c = await make(const Locale('es', 'MX'), {
        'pref.language': 'es',
        'pref.calendarCountry': 'AR',
      });
      expect(c.read(appLanguageProvider), AppLanguage.es);
      expect(c.read(calendarCountryProvider), 'AR');
      final pt = await make(const Locale('es', 'MX'), {'pref.language': 'pt'});
      expect(pt.read(appLanguageProvider), AppLanguage.pt);
      expect(pt.read(calendarCountryProvider), 'BR');
    });
  });
}

/// Abre o app como a main faz: migra e depois resolve idioma e calendário.
Future<(AppLanguage, String)> openApp(
  Locale device,
  Map<String, Object> stored,
) async {
  SharedPreferences.setMockInitialValues(stored);
  final prefs = await SharedPreferences.getInstance();
  await migrateLegacyLocale(prefs, device);
  final c = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      deviceLocaleProvider.overrideWithValue(device),
    ],
  );
  addTearDown(c.dispose);
  return (c.read(appLanguageProvider), c.read(calendarCountryProvider));
}

void migrationTests() {
  const old = {'terco.hora': '07:00'};
  test('usuário antigo en_BR sem escolha continua pt/BR', () async {
    expect(await openApp(const Locale('en', 'BR'), old), (
      AppLanguage.pt,
      'BR',
    ));
  });
  test('usuário antigo de_DE continua pt/BR', () async {
    expect(await openApp(const Locale('de', 'DE'), old), (
      AppLanguage.pt,
      'BR',
    ));
  });
  test('usuário antigo en_US passa a en/US', () async {
    expect(await openApp(const Locale('en', 'US'), old), (
      AppLanguage.en,
      'US',
    ));
  });
  test('usuário antigo es_MX continua es/MX', () async {
    expect(await openApp(const Locale('es', 'MX'), old), (
      AppLanguage.es,
      'MX',
    ));
  });
  test('instalação nova en_BR segue a regra nova: en/ROMANO', () async {
    expect(await openApp(const Locale('en', 'BR'), {}), (
      AppLanguage.en,
      'ROMANO',
    ));
  });
  test('roda uma vez só', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await migrateLegacyLocale(prefs, const Locale('en', 'BR'));
    await prefs.setString('terco.hora', '07:00');
    await migrateLegacyLocale(prefs, const Locale('en', 'BR'));
    expect(prefs.getString(kPrefLanguage), isNull);
  });
  test('quem já escolheu o idioma não é mexido', () async {
    final r = await openApp(const Locale('en', 'BR'), {
      ...old,
      kPrefLanguage: 'en',
    });
    expect(r.$1, AppLanguage.en);
  });
}
