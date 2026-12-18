import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/audio/audio_prefs.dart';
import 'package:rosario_vivo/features/audio/clips.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';
import 'package:rosario_vivo/l10n/app_localizations.dart';

/// Esqueleto do plano 13: os 8 idiomas novos (id, vi, ko, hu, nl, hr, sk, lt)
/// ligados sem conteúdo próprio. Estes testes valem antes e depois de cada
/// agente ligar o seu idioma.
(AppLanguage, String) choose(
  Locale device, {
  AppLanguage? lang,
  String? country,
}) {
  final l = resolveLanguage(device: device, manual: lang);
  return (l, resolveCalendarCountry(lang: l, device: device, manual: country));
}

const _novos = [
  AppLanguage.id,
  AppLanguage.vi,
  AppLanguage.ko,
  AppLanguage.hu,
  AppLanguage.nl,
  AppLanguage.hr,
  AppLanguage.sk,
  AppLanguage.lt,
];

void main() {
  test('idioma do celular → idioma e calendário dos 8 novos', () {
    for (final (device, lang, cal) in [
      (const Locale('id', 'ID'), AppLanguage.id, 'ID'),
      (const Locale('in', 'ID'), AppLanguage.id, 'ID'),
      (const Locale('vi', 'VN'), AppLanguage.vi, 'VN'),
      (const Locale('ko', 'KR'), AppLanguage.ko, 'KR'),
      (const Locale('hu', 'HU'), AppLanguage.hu, 'HU'),
      (const Locale('hu', 'US'), AppLanguage.hu, 'ROMANO'),
      (const Locale('hu'), AppLanguage.hu, 'ROMANO'),
      (const Locale('nl', 'NL'), AppLanguage.nl, 'NL'),
      (const Locale('nl', 'SR'), AppLanguage.nl, 'SR'),
      (const Locale('nl', 'BE'), AppLanguage.nl, 'BE'),
      (const Locale('nl', 'DE'), AppLanguage.nl, 'ROMANO'),
      (const Locale('hr', 'HR'), AppLanguage.hr, 'HR'),
      (const Locale('hr', 'BA'), AppLanguage.hr, 'BA'),
      (const Locale('sk', 'SK'), AppLanguage.sk, 'SK'),
      (const Locale('lt', 'LT'), AppLanguage.lt, 'LT'),
      // Outra língua num país do idioma novo vira o idioma do país.
      (const Locale('ru', 'LT'), AppLanguage.lt, 'LT'),
      (const Locale('sr', 'BA'), AppLanguage.hr, 'BA'),
      (const Locale('jv', 'ID'), AppLanguage.id, 'ID'),
      // Inglês continua inglês (como en_DE).
      (const Locale('en', 'HU'), AppLanguage.en, 'ROMANO'),
      (const Locale('en', 'NL'), AppLanguage.en, 'ROMANO'),
      // fr_BE continua francês e Bélgica.
      (const Locale('fr', 'BE'), AppLanguage.fr, 'BE'),
    ]) {
      expect(choose(device), (lang, cal), reason: '$device');
    }
  });

  test('a tabela do alemão continua igual', () {
    for (final (device, lang, cal) in [
      (const Locale('de', 'DE'), AppLanguage.de, 'DE'),
      (const Locale('de', 'AT'), AppLanguage.de, 'AT'),
      (const Locale('de', 'LI'), AppLanguage.de, 'LI'),
      (const Locale('de', 'CH'), AppLanguage.de, 'CH'),
      (const Locale('de', 'LU'), AppLanguage.de, 'LU'),
      (const Locale('de', 'US'), AppLanguage.de, 'ROMANO'),
      (const Locale('en', 'DE'), AppLanguage.en, 'ROMANO'),
      (const Locale('tr', 'DE'), AppLanguage.de, 'DE'),
      (const Locale('fr', 'CH'), AppLanguage.fr, 'CH'),
      (const Locale('it', 'CH'), AppLanguage.it, 'CH'),
      (const Locale('ja', 'JP'), AppLanguage.en, 'ROMANO'),
    ]) {
      expect(choose(device), (lang, cal), reason: '$device');
    }
  });

  test('listas de países e escolha manual do calendário', () {
    expect(kIndonesianCountries, {'ID'});
    expect(kVietnameseCountries, {'VN'});
    expect(kKoreanCountries, {'KR'});
    expect(kHungarianCountries, {'HU'});
    expect(kDutchCountries, {'NL', 'SR'});
    expect(kCroatianCountries, {'HR', 'BA'});
    expect(kSlovakCountries, {'SK'});
    expect(kLithuanianCountries, {'LT'});
    for (final c in kNewLanguageCountries) {
      expect(choose(const Locale('pt', 'BR'), country: c), (
        AppLanguage.pt,
        c,
      ), reason: c);
    }
    expect(
      choose(const Locale('hu', 'HU'), lang: AppLanguage.hu, country: 'XX'),
      (AppLanguage.hu, 'HU'),
    );
  });

  test('cada idioma novo: enum, Locale, nome gravado e configuração', () {
    expect(AppLanguage.values.sublist(8), _novos);
    expect(kIdiomasNovos.keys, [for (final l in _novos) l.name]);
    for (final l in _novos) {
      expect(l.name, isNot(contains('_')));
      expect(appLocale(l), Locale(l.name));
      expect(manualLanguage(l.name), l);
      final novo = idiomaNovo(l)!;
      expect(novo.code, l.name);
      expect(kIdiomasNovos[l.name], same(novo));
      expect(novo.countries, isNotEmpty);
      expect(
        AppLocalizations.supportedLocales,
        contains(Locale(l.name)),
        reason: l.name,
      );
    }
    for (final l in AppLanguage.values.take(8)) {
      expect(idiomaNovo(l), isNull);
    }
  });

  test('os nomes dos 8 idiomas aparecem na língua de cada um', () {
    final l = lookupAppLocalizations(const Locale('pt'));
    expect(
      [
        l.languageId,
        l.languageVi,
        l.languageKo,
        l.languageHu,
        l.languageNl,
        l.languageHr,
        l.languageSk,
        l.languageLt,
      ],
      [
        'Bahasa Indonesia',
        'Tiếng Việt',
        '한국어',
        'Magyar',
        'Nederlands',
        'Hrvatski',
        'Slovenčina',
        'Lietuvių',
      ],
    );
  });

  test('conteúdo, vozes, leituras e páginas legais existem', () {
    for (final l in _novos) {
      for (final f in [
        'terco.json',
        'oracoes.json',
        'novenas.json',
        'santos.json',
        'santoral_names.json',
      ]) {
        expect(File(contentPath(f, l)).existsSync(), isTrue, reason: '$l $f');
      }
      for (final v in RosaryVoice.values) {
        expect(
          File(voiceSampleAsset(v, l)).existsSync(),
          isTrue,
          reason: '$l $v',
        );
      }
      final novo = idiomaNovo(l)!;
      for (final c in {null, ...novo.countries}) {
        expect(readingsUrlFor(l, c), startsWith('https://'), reason: '$l');
      }
      expect(novo.termsPage, endsWith('.html'));
      expect(novo.privacyPage, endsWith('.html'));
      expect(readingRefFor(l, 'Jo 3,16-18'), isNotEmpty);
    }
  });

  test('datas dos 8 idiomas formatam', () async {
    final d = DateTime(2026, 12, 17);
    for (final l in _novos) {
      await initializeDateFormatting(dateLocale(l));
      final novo = idiomaNovo(l)!;
      for (final p in [
        longDatePattern(l),
        monthYearPattern(l),
        shortDatePattern(l),
        novo.monthDay,
        novo.novenaStart,
      ]) {
        expect(DateFormat(p, dateLocale(l)).format(d), isNotEmpty);
      }
    }
  });

  test('calendários dos 10 países novos e BE em holandês são válidos', () {
    for (final c in kNewLanguageCountries) {
      final r = rulesFromJson(
        File('assets/conteudo/calendarios/$c.json').readAsStringSync(),
      );
      expect(r.code, c);
      final pt = jsonDecode(
        File('assets/conteudo/calendarios/nomes_pt.$c.json').readAsStringSync(),
      );
      expect(pt, isA<Map<String, dynamic>>(), reason: c);
    }
    final be =
        jsonDecode(
              File(
                'assets/conteudo/calendarios/BE.nl.names.json',
              ).readAsStringSync(),
            )
            as Map<String, dynamic>;
    expect(be['nomes'], isA<Map<String, dynamic>>());
    for (final l in _novos) {
      final f = File('assets/conteudo/leituras_propias.${l.name}.json');
      expect(parseReadings(f.readAsStringSync()), isA<Map>(), reason: l.name);
    }
  });

  test('regras do Dia das Mães dos idiomas novos', () {
    expect(
      const MothersDayRule.nthSunday(5, 2).matches(DateTime(2026, 5, 10)),
      isTrue,
    );
    expect(
      const MothersDayRule.nthSunday(5, 2).matches(DateTime(2026, 5, 3)),
      isFalse,
    );
    expect(
      const MothersDayRule.nthSunday(5, 1).matches(DateTime(2026, 5, 3)),
      isTrue,
    );
    expect(
      const MothersDayRule.lastSunday(5).matches(DateTime(2026, 5, 31)),
      isTrue,
    );
    expect(
      const MothersDayRule.lastSunday(5).matches(DateTime(2026, 5, 24)),
      isFalse,
    );
    expect(
      const MothersDayRule.fixed(12, 22).matches(DateTime(2026, 12, 22)),
      isTrue,
    );
    expect(
      const MothersDayRule.fixed(12, 22).matches(DateTime(2026, 12, 23)),
      isFalse,
    );
  });
}
