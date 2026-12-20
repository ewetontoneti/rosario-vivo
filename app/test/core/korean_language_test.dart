import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/offering/special_days.dart';
import 'package:rosario_vivo/l10n/app_localizations_en.dart';
import 'package:rosario_vivo/l10n/app_localizations_ko.dart';

(AppLanguage, String) choose(
  Locale device, {
  AppLanguage? lang,
  String? country,
}) {
  final l = resolveLanguage(device: device, manual: lang);
  return (l, resolveCalendarCountry(lang: l, device: device, manual: country));
}

void main() {
  test('coreano: tabela de celular, idioma e calendário', () {
    for (final (device, lang, cal) in [
      (const Locale('ko', 'KR'), AppLanguage.ko, 'KR'),
      (const Locale('ko'), AppLanguage.ko, 'ROMANO'),
      (const Locale('ko', 'US'), AppLanguage.ko, 'ROMANO'),
      // Coreia do Norte: o app não tem calendário de lá.
      (const Locale('ko', 'KP'), AppLanguage.ko, 'ROMANO'),
      // Língua sem tradução no app, na Coreia, vira coreano.
      (const Locale('zh', 'KR'), AppLanguage.ko, 'KR'),
      (const Locale('ja', 'KR'), AppLanguage.ko, 'KR'),
      // Inglês continua inglês.
      (const Locale('en', 'KR'), AppLanguage.en, 'ROMANO'),
    ]) {
      expect(choose(device), (lang, cal), reason: '$device');
    }
    expect(
      choose(const Locale('ko', 'US'), lang: AppLanguage.ko, country: 'KR'),
      (AppLanguage.ko, 'KR'),
    );
  });

  test('datas em coreano: mês e dia da semana', () async {
    await initializeDateFormatting('ko');
    final d = DateTime(2026, 12, 17);
    expect(DateFormat(idiomaKo.longDate, 'ko').format(d), '12월 17일 목요일');
    expect(DateFormat(idiomaKo.monthYear, 'ko').format(d), '2026년 12월');
    expect(DateFormat(idiomaKo.monthDay, 'ko').format(d), '12월 17일 (목)');
    expect(DateFormat(idiomaKo.novenaStart, 'ko').format(d), '12월 17일');
  });

  test('8/12 em coreano: convite da padroeira na Coreia e fora dela', () {
    final ko = AppLocalizationsKo();
    for (final c in ['KR', 'ROMANO']) {
      expect(
        specialOfferMessage(DateTime(2027, 12, 8), ko, country: c),
        ko.offeringInviteAparecida,
        reason: c,
      );
      expect(
        isSpecialOfferDay(DateTime(2027, 12, 8), country: c, language: 'ko'),
        isTrue,
        reason: c,
      );
    }
    expect(ko.offeringInviteAparecida, contains('한국 교회의 수호자'));
    // 12/10 não é Aparecida em coreano.
    expect(
      specialOfferMessage(DateTime(2027, 10, 12), ko, country: 'KR'),
      isNot(ko.offeringInviteAparecida),
    );
    // Os outros idiomas não ganham o convite coreano.
    expect(
      specialOfferMessage(
        DateTime(2027, 12, 8),
        AppLocalizationsEn(),
        country: 'KR',
      ),
      isNot(ko.offeringInviteAparecida),
    );
  });

  test('Coreia: 어버이날 (8 de maio) é o Dia das Mães', () {
    for (final y in [2026, 2027, 2028]) {
      expect(isMothersDay('KR', DateTime(y, 5, 8)), isTrue, reason: '$y');
      expect(isMothersDay('KR', DateTime(y, 5, 9)), isFalse, reason: '$y');
    }
    var n = 0;
    for (
      var d = DateTime(2027, 1, 1);
      d.year == 2027;
      d = DateTime(d.year, d.month, d.day + 1)
    ) {
      if (isMothersDay('KR', d)) n++;
    }
    expect(n, 1);
  });
}
