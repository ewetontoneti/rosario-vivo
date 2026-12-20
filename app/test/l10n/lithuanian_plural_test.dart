import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/l10n/app_localizations_lt.dart';

void main() {
  final l = AppLocalizationsLt();

  test('plural lituano: 1 diena, 2 e 9 dienos, 10 e 11 dienų, 21 diena', () {
    expect(l.lifePlanNovenaDays(1), '1 novenos diena');
    expect(l.lifePlanNovenaDays(2), '2 novenos dienos');
    expect(l.lifePlanNovenaDays(9), '9 novenos dienos');
    expect(l.lifePlanNovenaDays(10), '10 novenos dienų');
    expect(l.lifePlanNovenaDays(11), '11 novenos dienų');
    expect(l.lifePlanNovenaDays(15), '15 novenos dienų');
    expect(l.lifePlanNovenaDays(21), '21 novenos diena');
    expect(l.lifePlanNovenaDays(22), '22 novenos dienos');
    expect(l.lifePlanRosaryDays(1), contains('1 diena su rožiniu'));
    expect(l.lifePlanRosaryDays(3), contains('3 dienos su rožiniu'));
    expect(l.lifePlanRosaryDays(12), contains('12 dienų su rožiniu'));
    expect(l.lifePlanRosaryDays(30), contains('30 dienų su rožiniu'));
  });

  test('toda mensagem lituana com plural tem one, few e other', () {
    final arb =
        jsonDecode(File('lib/l10n/app_lt.arb').readAsStringSync())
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

  test('nome do app em lituano sem acento e sem nome antigo', () {
    expect(l.appTitle, 'Rosario Vivo');
    final arb = File('lib/l10n/app_lt.arb').readAsStringSync();
    expect(arb, isNot(contains('Rosário')));
    expect(l.languageLt, 'Lietuvių');
    expect(l.calendarCountryName('LT'), 'Lietuva');
    expect(l.calendarCountryName('LV'), 'LV');
    expect(l.calendarCountryName('PL'), 'Lenkija');
    expect(l.calendarCountryName('DE'), 'Vokietija');
  });

  test('nada do inglês ficou no ARB lituano (fora nomes e créditos)', () {
    final lt =
        jsonDecode(File('lib/l10n/app_lt.arb').readAsStringSync())
            as Map<String, dynamic>;
    final en =
        jsonDecode(File('lib/l10n/app_en.arb').readAsStringSync())
            as Map<String, dynamic>;
    const iguais = {
      'appTitle',
      'lifePlanMarkNovena', // "novena" também em lituano
      'calendarBrazil',
      'reportErrorFallback',
      'offeringLink',
      'sleepTrack1',
    };
    for (final k in lt.keys) {
      if (k.startsWith('@') || k.startsWith('language')) continue;
      if (iguais.contains(k)) continue;
      expect(lt[k], isNot(en[k]), reason: k);
    }
  });

  test('datas em lituano: mês no genitivo com "d." e o mês sozinho', () async {
    await initializeDateFormatting('lt');
    final d = DateTime(2026, 12, 17);
    expect(dateLocale(AppLanguage.lt), 'lt');
    expect(
      DateFormat(longDatePattern(AppLanguage.lt), 'lt').format(d),
      'gruodžio 17 d., ketvirtadienis',
    );
    expect(
      DateFormat(monthYearPattern(AppLanguage.lt), 'lt').format(d),
      '2026 m. gruodis',
    );
    expect(
      DateFormat(idiomaLt.novenaStart, 'lt').format(DateTime(2027, 11, 7)),
      'lapkričio 7 d.',
    );
  });
}
