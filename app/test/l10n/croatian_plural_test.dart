import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:rosario_vivo/core/idiomas/idioma_hr.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/l10n/app_localizations_hr.dart';

void main() {
  final l = AppLocalizationsHr();

  test('plural croata: 1 dan, 2 a 4 dana, 5 dana, 21 dan', () {
    expect(l.lifePlanNovenaDays(1), '1 dan devetnice');
    expect(l.lifePlanNovenaDays(2), '2 dana devetnice');
    expect(l.lifePlanNovenaDays(5), '5 dana devetnice');
    expect(l.lifePlanNovenaDays(21), '21 dan devetnice');
    expect(l.lifePlanRosaryDays(1), contains('1 dan s krunicom'));
    expect(l.lifePlanRosaryDays(3), contains('3 dana s krunicom'));
    expect(l.lifePlanRosaryDays(11), contains('11 dana s krunicom'));
  });

  test('toda mensagem croata com plural tem one, few e other', () {
    final arb =
        jsonDecode(File('lib/l10n/app_hr.arb').readAsStringSync())
            as Map<String, dynamic>;
    var found = 0;
    for (final e in arb.entries) {
      final v = e.value;
      if (e.key.startsWith('@') || v is! String || !v.contains('plural')) {
        continue;
      }
      found++;
      for (final f in ['one{', 'few{', 'other{']) {
        expect(v, contains(f), reason: '${e.key} sem $f');
      }
    }
    expect(found, greaterThan(0));
  });

  test('nome do app em croata sem acento e sem nome antigo', () {
    expect(l.appTitle, 'Rosario Vivo');
    final arb = File('lib/l10n/app_hr.arb').readAsStringSync();
    expect(arb, isNot(contains('Rosário')));
    expect(arb, isNot(contains('Živa krunica')));
    expect(arb, isNot(contains('Živoj krunici')));
    expect(l.languageHr, 'Hrvatski');
    expect(l.calendarCountryName('HR'), 'Hrvatska');
    expect(l.calendarCountryName('BA'), 'Bosna i Hercegovina');
    expect(l.calendarCountryName('DE'), 'Njemačka');
  });

  test('nada do inglês ficou no ARB croata (fora nomes e créditos)', () {
    final hr =
        jsonDecode(File('lib/l10n/app_hr.arb').readAsStringSync())
            as Map<String, dynamic>;
    final en =
        jsonDecode(File('lib/l10n/app_en.arb').readAsStringSync())
            as Map<String, dynamic>;
    const iguais = {
      'appTitle',
      'calendarBrazil',
      'reportErrorFallback',
      'offeringLink',
      'sleepTrack1',
    };
    for (final k in hr.keys) {
      if (k.startsWith('@') || k.startsWith('language')) continue;
      if (iguais.contains(k)) continue;
      expect(hr[k], isNot(en[k]), reason: k);
    }
  });

  test('datas em croata: dia, mês no genitivo e mês do calendário', () async {
    await initializeDateFormatting('hr');
    final d = DateTime(2026, 12, 17);
    expect(dateLocale(AppLanguage.hr), 'hr');
    expect(
      DateFormat(longDatePattern(AppLanguage.hr), 'hr').format(d),
      'četvrtak, 17. prosinca',
    );
    expect(
      DateFormat(monthYearPattern(AppLanguage.hr), 'hr').format(d),
      'prosinac 2026.',
    );
    expect(
      DateFormat(idiomaHr.novenaStart, 'hr').format(DateTime(2027, 7, 4)),
      '4. srpnja',
    );
  });
}
