import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:rosario_vivo/core/idiomas/idioma_id.dart';
import 'package:rosario_vivo/features/offering/special_days.dart';
import 'package:rosario_vivo/l10n/app_localizations_id.dart';

void main() {
  final l = AppLocalizationsId();

  test('plural indonésio: um e outros dias de novena', () {
    expect(l.lifePlanNovenaDays(1), contains('1'));
    expect(l.lifePlanNovenaDays(5), contains('5'));
    expect(l.lifePlanRosaryDays(3), contains('3'));
  });

  test('nome do app sem acento, nenhuma mensagem em inglês esquecida', () {
    expect(l.appTitle, 'Rosario Vivo');
    final arb =
        jsonDecode(File('lib/l10n/app_id.arb').readAsStringSync())
            as Map<String, dynamic>;
    final en =
        jsonDecode(File('lib/l10n/app_en.arb').readAsStringSync())
            as Map<String, dynamic>;
    expect(jsonEncode(arb), isNot(contains('Rosário')));
    // Só nomes próprios e de idiomas podem ficar iguais ao inglês.
    const iguais = {
      'appTitle', 'themeSepia', 'reportErrorFallback', 'sleepTrack1', //
      'novenas', 'lifePlanMarkNovena',
    };
    for (final e in arb.entries) {
      if (e.key.startsWith('@') || e.key.startsWith('language')) continue;
      if (iguais.contains(e.key)) continue;
      expect(e.value, isNot(en[e.key]), reason: e.key);
    }
    expect(l.languageId, 'Bahasa Indonesia');
    expect(l.calendarCountryName('ID'), 'Indonesia');
    expect(l.mysteryOrdinal('1', 'gozosos'), 'Peristiwa Gembira Pertama');
  });

  test('datas em indonésio', () async {
    await initializeDateFormatting('id');
    final d = DateTime(2026, 12, 17);
    expect(DateFormat(idiomaId.longDate, 'id').format(d), 'Kamis, 17 Desember');
    expect(DateFormat(idiomaId.monthYear, 'id').format(d), 'Desember 2026');
  });

  test('Hari Ibu (22/12) e padroeira (15/8) em indonésio', () {
    expect(isMothersDay('ID', DateTime(2027, 12, 22)), isTrue);
    expect(isMothersDay('ID', DateTime(2027, 5, 9)), isFalse);
    expect(
      specialOfferMessage(DateTime(2027, 12, 22), l, country: 'ID'),
      l.offeringInviteMothersDay,
    );
    expect(
      specialOfferMessage(DateTime(2027, 8, 15), l, country: 'ID'),
      l.offeringInviteAparecida,
    );
    expect(
      specialOfferMessage(DateTime(2027, 10, 12), l, country: 'ID'),
      l.offeringInviteRosaryMonth,
    );
  });
}
