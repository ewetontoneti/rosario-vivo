import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:rosario_vivo/core/idiomas/idioma_vi.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/offering/special_days.dart';
import 'package:rosario_vivo/l10n/app_localizations_en.dart';
import 'package:rosario_vivo/l10n/app_localizations_vi.dart';

(AppLanguage, String) choose(
  Locale device, {
  AppLanguage? lang,
  String? country,
}) {
  final l = resolveLanguage(device: device, manual: lang);
  return (l, resolveCalendarCountry(lang: l, device: device, manual: country));
}

void main() {
  test('vietnamita: tabela de celular, idioma e calendário', () {
    for (final (device, lang, cal) in [
      (const Locale('vi', 'VN'), AppLanguage.vi, 'VN'),
      (const Locale('vi'), AppLanguage.vi, 'ROMANO'),
      (const Locale('vi', 'US'), AppLanguage.vi, 'ROMANO'),
      (const Locale('vi', 'AU'), AppLanguage.vi, 'ROMANO'),
      // Língua sem tradução no app, no Vietnã, vira vietnamita.
      (const Locale('zh', 'VN'), AppLanguage.vi, 'VN'),
      // Francês continua francês (calendário romano fora da França).
      (const Locale('fr', 'VN'), AppLanguage.fr, 'ROMANO'),
      // Inglês continua inglês.
      (const Locale('en', 'VN'), AppLanguage.en, 'ROMANO'),
    ]) {
      expect(choose(device), (lang, cal), reason: '$device');
    }
    expect(
      choose(const Locale('vi', 'US'), lang: AppLanguage.vi, country: 'VN'),
      (AppLanguage.vi, 'VN'),
    );
  });

  test('datas em vietnamita: dia da semana e mês por extenso', () async {
    await initializeDateFormatting('vi');
    final d = DateTime(2026, 12, 17);
    expect(DateFormat(idiomaVi.longDate, 'vi').format(d), contains('17'));
    expect(
      DateFormat(idiomaVi.longDate, 'vi').format(d).toLowerCase(),
      contains('thứ năm'),
    );
    expect(DateFormat(idiomaVi.monthYear, 'vi').format(d), 'Tháng 12 năm 2026');
    expect(DateFormat(idiomaVi.novenaStart, 'vi').format(d), '17/12');
  });

  test('15/8 em vietnamita: convite de La Vang no Vietnã e fora dele', () {
    final vi = AppLocalizationsVi();
    for (final c in ['VN', 'ROMANO']) {
      expect(
        specialOfferMessage(DateTime(2027, 8, 15), vi, country: c),
        vi.offeringInviteAparecida,
        reason: c,
      );
      expect(
        isSpecialOfferDay(DateTime(2027, 8, 15), country: c, language: 'vi'),
        isTrue,
        reason: c,
      );
    }
    // 12/10 não é Aparecida em vietnamita.
    expect(
      specialOfferMessage(DateTime(2027, 10, 12), vi, country: 'VN'),
      isNot(vi.offeringInviteAparecida),
    );
    // Os outros idiomas não ganham o convite vietnamita.
    expect(
      specialOfferMessage(
        DateTime(2027, 8, 15),
        AppLocalizationsEn(),
        country: 'VN',
      ),
      isNot(vi.offeringInviteAparecida),
    );
  });

  test('o Vietnã não tem Dia das Mães no app (não há data única)', () {
    var dia = DateTime(2027, 1, 1);
    while (dia.year == 2027) {
      expect(isMothersDay('VN', dia), isFalse, reason: '$dia');
      dia = dia.add(const Duration(days: 1));
    }
  });
}
