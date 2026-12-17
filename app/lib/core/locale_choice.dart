import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'prefs.dart';

/// Países de língua espanhola que o app atende (Cuba fica de fora).
const kSpanishCountries = {
  'MX', 'CO', 'AR', 'ES', 'PE', 'VE', 'EC', 'CL', 'GT', 'BO', 'PY', //
  'DO', 'HN', 'CR', 'SV', 'NI', 'PA', 'UY', 'PR', 'GQ', 'US',
};

/// Países de língua inglesa que o app atende. Os EUA estão nas duas listas.
const kEnglishCountries = {
  'PH', 'US', 'NG', 'IN', 'UG', 'TZ', 'KE', 'CA', //
  'GB', 'IE', 'AU', 'NZ', 'GH', 'ZM', 'MW', 'ZA',
};

/// Países de língua portuguesa (fora o Brasil) que o app atende.
const kPortugueseCountries = {'PT', 'AO', 'MZ', 'CV', 'GW', 'ST', 'TL'};

/// Países de língua francesa que o app atende.
const kFrenchCountries = {
  'FR', 'BE', 'CH', 'LU', 'CA', 'HT', 'CD', 'CM', 'CI', 'MG', //
  'BI', 'RW', 'BF', 'SN', 'TG', 'BJ', 'GA', 'CG',
};

/// Países de língua italiana que o app atende (a Suíça fica em
/// [kFrenchCountries]; o calendário suíço também serve ao italiano).
const kItalianCountries = {'IT', 'SM', 'VA'};

/// País de língua polonesa que o app atende.
const kPolishCountries = {'PL'};

/// Países de língua alemã com calendário próprio. A Suíça e Luxemburgo ficam em
/// [kFrenchCountries]; com o app em alemão também têm calendário (nomes em
/// alemão).
const kGermanCountries = {'DE', 'AT', 'LI'};

/// Calendário geral, para quem usa o app em espanhol fora da lista.
const kRomanCalendar = 'ROMANO';

const kBrazilCalendar = 'BR';

enum AppLanguage { pt, es, en, ptPT, fr, it, pl, de }

const kPrefLanguage = 'pref.language';
const kPrefCalendarCountry = 'pref.calendarCountry';

/// Línguas europeias de países francófonos (BE, CH, LU) que NÃO viram francês
/// sozinhas: mantêm o inglês de antes. Línguas africanas locais viram fr.
const _notFrenchFallback = {'nl', 'rm', 'lb'};

/// Idioma do app. Ordem: escolha manual; celular em `pt` com país de
/// [kPortugueseCountries] → `ptPT`; outro `pt` (inclusive sem país) → `pt`;
/// em `es`; em `en`; em `fr`; em `it`; em `pl`; em `de`; outro idioma num país de língua inglesa;
/// num país de língua espanhola; num país de língua francesa; num país de
/// língua italiana; num país de língua polonesa; num país de língua alemã;
/// qualquer outro caso, inglês.
AppLanguage resolveLanguage({required Locale device, AppLanguage? manual}) {
  if (manual != null) return manual;
  switch (device.languageCode) {
    case 'pt':
      return kPortugueseCountries.contains(device.countryCode)
          ? AppLanguage.ptPT
          : AppLanguage.pt;
    case 'es':
      return AppLanguage.es;
    case 'en':
      return AppLanguage.en;
    case 'fr':
      return AppLanguage.fr;
    case 'it':
      return AppLanguage.it;
    case 'pl':
      return AppLanguage.pl;
    case 'de':
      return AppLanguage.de;
  }
  final country = device.countryCode;
  if (kEnglishCountries.contains(country)) return AppLanguage.en;
  if (kSpanishCountries.contains(country)) return AppLanguage.es;
  if (kFrenchCountries.contains(country) &&
      !_notFrenchFallback.contains(device.languageCode)) {
    return AppLanguage.fr;
  }
  if (kItalianCountries.contains(country)) return AppLanguage.it;
  if (kPolishCountries.contains(country)) return AppLanguage.pl;
  if (kGermanCountries.contains(country)) return AppLanguage.de;
  return AppLanguage.en;
}

/// País do calendário: `BR`, um código de [kSpanishCountries], de
/// [kEnglishCountries], de [kPortugueseCountries], de [kFrenchCountries] ou de
/// [kItalianCountries], ou `ROMANO`. Ordem: escolha manual; português → `BR`;
/// espanhol com país do celular em [kSpanishCountries] → o país; inglês com
/// país em [kEnglishCountries] → o país; francês com país em
/// [kFrenchCountries] → o país; italiano com país em [kItalianCountries] ou `CH`
/// → o país; senão `ROMANO`.
String resolveCalendarCountry({
  required AppLanguage lang,
  required Locale device,
  String? manual,
}) {
  if (manual != null &&
      (manual == kBrazilCalendar ||
          manual == kRomanCalendar ||
          kSpanishCountries.contains(manual) ||
          kEnglishCountries.contains(manual) ||
          kPortugueseCountries.contains(manual) ||
          kFrenchCountries.contains(manual) ||
          kItalianCountries.contains(manual) ||
          kPolishCountries.contains(manual) ||
          kGermanCountries.contains(manual))) {
    return manual;
  }
  if (lang == AppLanguage.pt) return kBrazilCalendar;
  final country = device.countryCode;
  if (lang == AppLanguage.ptPT) {
    return kPortugueseCountries.contains(country) ? country! : 'PT';
  }
  if (lang == AppLanguage.fr) {
    return kFrenchCountries.contains(country) ? country! : kRomanCalendar;
  }
  if (lang == AppLanguage.it) {
    return kItalianCountries.contains(country) || country == 'CH'
        ? country!
        : kRomanCalendar;
  }
  if (lang == AppLanguage.pl) {
    return kPolishCountries.contains(country) ? country! : kRomanCalendar;
  }
  if (lang == AppLanguage.de) {
    // DE, AT e LI têm o próprio calendário; CH e LU, o calendário do país com
    // os nomes em alemão.
    return kGermanCountries.contains(country) ||
            country == 'CH' ||
            country == 'LU'
        ? country!
        : kRomanCalendar;
  }
  final list = lang == AppLanguage.es ? kSpanishCountries : kEnglishCountries;
  if (country != null && list.contains(country)) return country;
  return kRomanCalendar;
}

/// Nome do idioma para o `DateFormat`.
String dateLocale(AppLanguage l) => switch (l) {
  AppLanguage.pt => 'pt_BR',
  AppLanguage.es => 'es',
  AppLanguage.en => 'en',
  AppLanguage.ptPT => 'pt_PT',
  AppLanguage.fr => 'fr',
  AppLanguage.it => 'it',
  AppLanguage.pl => 'pl',
  AppLanguage.de => 'de',
};

/// `Locale` do `MaterialApp`: o português de Portugal usa `pt_PT`.
Locale appLocale(AppLanguage l) =>
    l == AppLanguage.ptPT ? const Locale('pt', 'PT') : Locale(l.name);

/// Padrões de data por idioma: o inglês não leva "de" nem o dia antes do mês.
/// O francês e o italiano também não levam "de": "mercredi 17 décembre",
/// "giovedì 17 dicembre".
String longDatePattern(AppLanguage l) => switch (l) {
  AppLanguage.en => 'EEEE, MMMM d',
  AppLanguage.fr || AppLanguage.it => 'EEEE d MMMM',
  AppLanguage.pl => 'EEEE, d MMMM',
  AppLanguage.de => 'EEEE, d. MMMM',
  _ => "EEEE, d 'de' MMMM",
};

String monthYearPattern(AppLanguage l) => switch (l) {
  AppLanguage.en => 'MMMM y',
  AppLanguage.fr || AppLanguage.it => 'MMMM y',
  AppLanguage.pl => 'LLLL y',
  AppLanguage.de => 'MMMM y',
  _ => "MMMM 'de' y",
};

String shortDatePattern(AppLanguage l) => switch (l) {
  AppLanguage.en => 'EEEE, MMM d',
  AppLanguage.fr => 'EEEE d MMM',
  _ => 'EEEE, d/M',
};

/// Caminho de um arquivo de conteúdo: `es` fica em `assets/conteudo/es/` e
/// `en` em `assets/conteudo/en/` e `ptPT` em `assets/conteudo/pt_PT/`.
String contentPath(String file, AppLanguage l) => switch (l) {
  AppLanguage.pt => 'assets/conteudo/$file',
  AppLanguage.es => 'assets/conteudo/es/$file',
  AppLanguage.en => 'assets/conteudo/en/$file',
  AppLanguage.ptPT => 'assets/conteudo/pt_PT/$file',
  AppLanguage.fr => 'assets/conteudo/fr/$file',
  AppLanguage.it => 'assets/conteudo/it/$file',
  AppLanguage.pl => 'assets/conteudo/pl/$file',
  // TODO(de) Tarefa 2: conteúdo em alemão (por ora, o inglês)
  AppLanguage.de => 'assets/conteudo/en/$file',
};

const kPrefLocaleMigrated = 'migracao.idioma120';

/// Primeira abertura da 1.2.0: quem já usava o app e nunca escolheu o idioma
/// fica como estava na 1.1.0. Se a regra antiga dava português, grava `pt` (e
/// o calendário `BR`); se dava espanhol, deixa a regra nova decidir. Roda uma
/// vez só; instalação nova não é afetada.
Future<void> migrateLegacyLocale(SharedPreferences prefs, Locale device) async {
  if (prefs.getBool(kPrefLocaleMigrated) ?? false) return;
  final usedBefore = prefs.getKeys().isNotEmpty;
  if (usedBefore && prefs.getString(kPrefLanguage) == null) {
    final code = device.languageCode;
    final oldIsEs =
        code == 'es' ||
        (code != 'pt' && kSpanishCountries.contains(device.countryCode));
    if (!oldIsEs) {
      await prefs.setString(kPrefLanguage, AppLanguage.pt.name);
      final cal = prefs.getString(kPrefCalendarCountry);
      if (cal == null || cal.isEmpty) {
        await prefs.setString(kPrefCalendarCountry, kBrazilCalendar);
      }
    }
  }
  await prefs.setBool(kPrefLocaleMigrated, true);
}

/// Idioma do celular (nos testes é sobrescrito).
final deviceLocaleProvider = Provider<Locale>(
  (ref) => PlatformDispatcher.instance.locale,
);

/// Escolha do idioma gravada nos ajustes; `null` é automático.
AppLanguage? manualLanguage(String? stored) => switch (stored) {
  'pt' => AppLanguage.pt,
  'es' => AppLanguage.es,
  'en' => AppLanguage.en,
  'ptPT' => AppLanguage.ptPT,
  'fr' => AppLanguage.fr,
  'it' => AppLanguage.it,
  'pl' => AppLanguage.pl,
  'de' => AppLanguage.de,
  _ => null,
};

/// Idioma do app: a escolha manual ou, sem ela, o do celular.
final appLanguageProvider = Provider<AppLanguage>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return resolveLanguage(
    device: ref.watch(deviceLocaleProvider),
    manual: manualLanguage(prefs.getString(kPrefLanguage)),
  );
});

/// País do calendário: a escolha manual ou, sem ela, o automático.
final calendarCountryProvider = Provider<String>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return resolveCalendarCountry(
    lang: ref.watch(appLanguageProvider),
    device: ref.watch(deviceLocaleProvider),
    manual: prefs.getString(kPrefCalendarCountry),
  );
});

/// Grava as escolhas de idioma e país e faz o app inteiro trocar na hora.
class LocaleChoices {
  LocaleChoices(this._ref);
  final Ref _ref;

  /// Idioma escolhido; `null` é automático.
  AppLanguage? get language => manualLanguage(
    _ref.read(sharedPreferencesProvider).getString(kPrefLanguage),
  );

  /// País escolhido (`BR`, `ROMANO` ou um país); `null` é automático.
  String? get calendar =>
      _ref.read(sharedPreferencesProvider).getString(kPrefCalendarCountry);

  Future<void> setLanguage(AppLanguage? l) async {
    final p = _ref.read(sharedPreferencesProvider);
    if (l == null) {
      await p.remove(kPrefLanguage);
    } else {
      await p.setString(kPrefLanguage, l.name);
    }
    _ref.invalidate(appLanguageProvider);
    _ref.invalidate(calendarCountryProvider);
  }

  Future<void> setCalendar(String? code) async {
    final p = _ref.read(sharedPreferencesProvider);
    if (code == null) {
      await p.remove(kPrefCalendarCountry);
    } else {
      await p.setString(kPrefCalendarCountry, code);
    }
    _ref.invalidate(calendarCountryProvider);
  }
}

final localeChoicesProvider = Provider<LocaleChoices>(LocaleChoices.new);
