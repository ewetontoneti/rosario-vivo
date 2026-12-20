import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/l10n/app_localizations_sk.dart';

void main() {
  final l = AppLocalizationsSk();

  test('plural eslovaco: 1 deň, 2 a 4 dni, 5 dní, 21 dní', () {
    expect(l.lifePlanNovenaDays(1), '1 deň novény');
    expect(l.lifePlanNovenaDays(2), '2 dni novény');
    expect(l.lifePlanNovenaDays(4), '4 dni novény');
    expect(l.lifePlanNovenaDays(5), '5 dní novény');
    expect(l.lifePlanNovenaDays(21), '21 dní novény');
    expect(l.lifePlanRosaryDays(1), contains('1 deň s ružencom'));
    expect(l.lifePlanRosaryDays(3), contains('3 dni s ružencom'));
    expect(l.lifePlanRosaryDays(11), contains('11 dní s ružencom'));
  });

  test('toda mensagem eslovaca com plural tem one, few e other', () {
    final arb =
        jsonDecode(File('lib/l10n/app_sk.arb').readAsStringSync())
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

  test('nome do app em eslovaco sem acento e sem nome antigo', () {
    expect(l.appTitle, 'Rosario Vivo');
    final arb = File('lib/l10n/app_sk.arb').readAsStringSync();
    expect(arb, isNot(contains('Rosário')));
    expect(arb, isNot(contains('Živý ruženec')));
    expect(l.languageSk, 'Slovenčina');
    expect(l.calendarCountryName('SK'), 'Slovensko');
    expect(l.calendarCountryName('CZ'), 'CZ');
    expect(l.calendarCountryName('DE'), 'Nemecko');
    expect(l.calendarCountryName('HU'), 'Maďarsko');
  });

  test('nada do inglês ficou no ARB eslovaco (fora nomes e créditos)', () {
    final sk =
        jsonDecode(File('lib/l10n/app_sk.arb').readAsStringSync())
            as Map<String, dynamic>;
    final en =
        jsonDecode(File('lib/l10n/app_en.arb').readAsStringSync())
            as Map<String, dynamic>;
    const iguais = {
      'appTitle',
      'seasonAdvent', // "Advent" também em eslovaco
      'calendarBrazil',
      'reportErrorFallback',
      'offeringLink',
      'sleepTrack1',
    };
    for (final k in sk.keys) {
      if (k.startsWith('@') || k.startsWith('language')) continue;
      if (iguais.contains(k)) continue;
      expect(sk[k], isNot(en[k]), reason: k);
    }
  });

  test('datas em eslovaco: dia, mês no genitivo e mês do calendário', () async {
    await initializeDateFormatting('sk');
    final d = DateTime(2026, 12, 17);
    expect(dateLocale(AppLanguage.sk), 'sk');
    expect(
      DateFormat(longDatePattern(AppLanguage.sk), 'sk').format(d),
      'štvrtok, 17. decembra',
    );
    expect(
      DateFormat(monthYearPattern(AppLanguage.sk), 'sk').format(d),
      'december 2026',
    );
    expect(
      DateFormat(idiomaSk.novenaStart, 'sk').format(DateTime(2027, 9, 6)),
      '6. septembra',
    );
  });
}
