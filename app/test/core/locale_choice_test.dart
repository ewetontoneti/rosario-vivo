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
  test('fr_FR vira francês e França; fr_CA vira francês e Canadá', () {
    expect(choose(const Locale('fr', 'FR')), (AppLanguage.fr, 'FR'));
    expect(choose(const Locale('fr', 'CA')), (AppLanguage.fr, 'CA'));
  });
  test('en_CA continua inglês e Canadá', () {
    expect(choose(const Locale('en', 'CA')), (AppLanguage.en, 'CA'));
  });
  test('fr_US vira francês e calendário romano', () {
    expect(choose(const Locale('fr', 'US')), (AppLanguage.fr, 'ROMANO'));
  });
  test('língua local africana vira francês com o país', () {
    for (final (lang, c) in [
      ('ln', 'CD'),
      ('wo', 'SN'),
      ('rw', 'RW'),
      ('mg', 'MG'),
    ]) {
      expect(choose(Locale(lang, c)), (AppLanguage.fr, c));
    }
  });
  test('rm e lb em país francófono seguem em inglês', () {
    // nl_BE virou holandês com a Bélgica no plano 13
    // (new_languages_skeleton_test.dart).
    for (final (lang, c) in [('rm', 'CH'), ('lb', 'LU')]) {
      expect(choose(Locale(lang, c)), (AppLanguage.en, 'ROMANO'));
    }
  });
  test('italiano: it_IT, it_SM, it_VA e it_CH viram italiano e o país', () {
    for (final c in ['IT', 'SM', 'VA', 'CH']) {
      expect(choose(Locale('it', c)), (AppLanguage.it, c));
    }
  });
  test('it_US e it_BR viram italiano e calendário romano', () {
    expect(choose(const Locale('it', 'US')), (AppLanguage.it, 'ROMANO'));
    expect(choose(const Locale('it', 'BR')), (AppLanguage.it, 'ROMANO'));
    expect(choose(const Locale('it')), (AppLanguage.it, 'ROMANO'));
  });
  test('fr_CH continua francês e Suíça; de_CH vira alemão e Suíça', () {
    expect(choose(const Locale('fr', 'CH')), (AppLanguage.fr, 'CH'));
    expect(choose(const Locale('de', 'CH')), (AppLanguage.de, 'CH'));
  });
  test('outra língua na Itália, San Marino e Vaticano vira italiano', () {
    expect(choose(const Locale('tr', 'IT')), (AppLanguage.it, 'IT'));
    expect(choose(const Locale('sc', 'IT')), (AppLanguage.it, 'IT'));
    expect(choose(const Locale('la', 'VA')), (AppLanguage.it, 'VA'));
  });
  test('en_IT continua inglês e calendário romano (como en_FR e en_ES)', () {
    expect(choose(const Locale('en', 'IT')), (AppLanguage.en, 'ROMANO'));
  });
  test('italiano: calendário manual de IT, SM e VA, recusa o de fora', () {
    expect(kItalianCountries, {'IT', 'SM', 'VA'});
    for (final c in kItalianCountries) {
      expect(
        choose(const Locale('it', 'IT'), lang: AppLanguage.it, country: c),
        (AppLanguage.it, c),
      );
    }
    expect(
      choose(const Locale('it', 'IT'), lang: AppLanguage.it, country: 'XX'),
      (AppLanguage.it, 'IT'),
    );
  });
  test('it: locale do app, datas e nome gravado', () {
    expect(appLocale(AppLanguage.it), const Locale('it'));
    expect(dateLocale(AppLanguage.it), 'it');
    expect(manualLanguage('it'), AppLanguage.it);
    expect(AppLanguage.it.name, 'it');
  });
  test(
    'polonês: pl_PL vira polonês e Polônia; pl_US e pl_GB, calendário romano',
    () {
      expect(choose(const Locale('pl', 'PL')), (AppLanguage.pl, 'PL'));
      expect(choose(const Locale('pl', 'US')), (AppLanguage.pl, 'ROMANO'));
      expect(choose(const Locale('pl', 'GB')), (AppLanguage.pl, 'ROMANO'));
      expect(choose(const Locale('pl')), (AppLanguage.pl, 'ROMANO'));
    },
  );
  test('uk_PL e tr_PL viram polonês e Polônia; en_PL segue o en_IT', () {
    expect(choose(const Locale('uk', 'PL')), (AppLanguage.pl, 'PL'));
    expect(choose(const Locale('tr', 'PL')), (AppLanguage.pl, 'PL'));
    expect(choose(const Locale('en', 'PL')), (AppLanguage.en, 'ROMANO'));
  });
  test('polonês: calendário manual PL, recusa o de fora', () {
    expect(kPolishCountries, {'PL'});
    expect(
      choose(const Locale('pl', 'US'), lang: AppLanguage.pl, country: 'PL'),
      (AppLanguage.pl, 'PL'),
    );
    expect(
      choose(const Locale('pl', 'PL'), lang: AppLanguage.pl, country: 'XX'),
      (AppLanguage.pl, 'PL'),
    );
  });
  test('pl: locale do app, datas, nome gravado e pasta de conteúdo', () {
    expect(appLocale(AppLanguage.pl), const Locale('pl'));
    expect(dateLocale(AppLanguage.pl), 'pl');
    expect(manualLanguage('pl'), AppLanguage.pl);
    expect(AppLanguage.pl.name, 'pl');
    expect(AppLanguage.values[6], AppLanguage.pl);
  });
  test('francês: calendário manual dos 18 países, recusa o de fora', () {
    expect(kFrenchCountries.length, 18);
    for (final c in kFrenchCountries) {
      expect(
        choose(const Locale('fr', 'FR'), lang: AppLanguage.fr, country: c),
        (AppLanguage.fr, c),
      );
    }
    expect(
      choose(const Locale('fr', 'FR'), lang: AppLanguage.fr, country: 'XX'),
      (AppLanguage.fr, 'FR'),
    );
  });
  test('fr: locale do app, datas e nome gravado', () {
    expect(appLocale(AppLanguage.fr), const Locale('fr'));
    expect(dateLocale(AppLanguage.fr), 'fr');
    expect(manualLanguage('fr'), AppLanguage.fr);
    expect(AppLanguage.fr.name, 'fr');
  });
  test('pt_PT, pt_AO, pt_MZ e pt_TL viram português de Portugal e o país', () {
    for (final c in ['PT', 'AO', 'MZ', 'TL', 'CV', 'GW', 'ST']) {
      expect(choose(Locale('pt', c)), (AppLanguage.ptPT, c));
    }
  });
  test('pt_CH continua português do Brasil e Brasil', () {
    expect(choose(const Locale('pt', 'CH')), (AppLanguage.pt, 'BR'));
  });
  test('pt_BR e pt sem país continuam Brasil', () {
    expect(choose(const Locale('pt', 'BR')), (AppLanguage.pt, 'BR'));
    expect(choose(const Locale('pt')), (AppLanguage.pt, 'BR'));
  });
  test('escolha manual ptPT num pt_BR dá ptPT e calendário PT', () {
    expect(choose(const Locale('pt', 'BR'), lang: AppLanguage.ptPT), (
      AppLanguage.ptPT,
      'PT',
    ));
  });
  test('ptPT aceita calendário manual dos 7 países e recusa o de fora', () {
    for (final c in kPortugueseCountries) {
      expect(
        choose(const Locale('pt', 'BR'), lang: AppLanguage.ptPT, country: c),
        (AppLanguage.ptPT, c),
      );
    }
    expect(
      choose(const Locale('pt', 'PT'), lang: AppLanguage.ptPT, country: 'XX'),
      (AppLanguage.ptPT, 'PT'),
    );
  });
  test('ptPT: locale do app, datas e nome gravado', () {
    expect(appLocale(AppLanguage.ptPT), const Locale('pt', 'PT'));
    expect(appLocale(AppLanguage.pt), const Locale('pt'));
    expect(dateLocale(AppLanguage.ptPT), 'pt_PT');
    expect(manualLanguage('ptPT'), AppLanguage.ptPT);
    expect(AppLanguage.ptPT.name, 'ptPT');
  });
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
  test('alemão: tabela de celular, idioma e calendário', () {
    for (final (device, lang, cal) in [
      (const Locale('de', 'DE'), AppLanguage.de, 'DE'),
      (const Locale('de', 'AT'), AppLanguage.de, 'AT'),
      (const Locale('de', 'LI'), AppLanguage.de, 'LI'),
      (const Locale('de', 'CH'), AppLanguage.de, 'CH'),
      (const Locale('de', 'LU'), AppLanguage.de, 'LU'),
      (const Locale('de', 'US'), AppLanguage.de, 'ROMANO'),
      (const Locale('de'), AppLanguage.de, 'ROMANO'),
      (const Locale('de', 'PL'), AppLanguage.de, 'ROMANO'),
      (const Locale('de', 'IT'), AppLanguage.de, 'ROMANO'),
      (const Locale('tr', 'DE'), AppLanguage.de, 'DE'),
      (const Locale('tr', 'AT'), AppLanguage.de, 'AT'),
      (const Locale('en', 'DE'), AppLanguage.en, 'ROMANO'),
      (const Locale('fr', 'CH'), AppLanguage.fr, 'CH'),
      (const Locale('it', 'CH'), AppLanguage.it, 'CH'),
      (const Locale('fr', 'LU'), AppLanguage.fr, 'LU'),
    ]) {
      expect(choose(device), (lang, cal), reason: '$device');
    }
  });
  test(
    'alemão: países, calendário manual DE/AT/LI/CH/LU, recusa o de fora',
    () {
      expect(kGermanCountries, {'DE', 'AT', 'LI'});
      for (final c in ['DE', 'AT', 'LI', 'CH', 'LU']) {
        expect(
          choose(const Locale('de', 'US'), lang: AppLanguage.de, country: c),
          (AppLanguage.de, c),
        );
      }
      expect(
        choose(const Locale('de', 'DE'), lang: AppLanguage.de, country: 'XX'),
        (AppLanguage.de, 'DE'),
      );
    },
  );
  test('de: locale do app, datas, nome gravado, pasta e ordem do enum', () {
    expect(appLocale(AppLanguage.de), const Locale('de'));
    expect(dateLocale(AppLanguage.de), 'de');
    expect(manualLanguage('de'), AppLanguage.de);
    expect(AppLanguage.de.name, 'de');
    // Plano 13: os 8 idiomas novos vêm depois do alemão.
    expect(AppLanguage.values[7], AppLanguage.de);
    expect(contentPath('x.json', AppLanguage.de), isNotEmpty);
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
    expect(choose(const Locale('ja', 'JP')), (AppLanguage.en, 'ROMANO'));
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
    // Fora dos países de língua portuguesa da lista, pt continua Brasil.
    for (final c in ['BR', 'CH', 'US']) {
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
