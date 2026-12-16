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
  test('en_US vira espanhol e Estados Unidos', () {
    expect(choose(const Locale('en', 'US')), (AppLanguage.es, 'US'));
  });
  test('ca_ES vira espanhol e Espanha', () {
    expect(choose(const Locale('ca', 'ES')), (AppLanguage.es, 'ES'));
  });
  test('en_GB vira português e Brasil', () {
    expect(choose(const Locale('en', 'GB')), (AppLanguage.pt, 'BR'));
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
