import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:rosario_vivo/app.dart';
import 'package:rosario_vivo/core/locale_choice.dart';

import '../helpers/app_harness.dart';

void main() {
  test('padrões de data em francês não levam "de"', () async {
    await initializeDateFormatting('fr');
    final d = DateTime(2026, 12, 17);
    final long = DateFormat(
      longDatePattern(AppLanguage.fr),
      dateLocale(AppLanguage.fr),
    ).format(d);
    final month = DateFormat(
      monthYearPattern(AppLanguage.fr),
      dateLocale(AppLanguage.fr),
    ).format(d);
    final short = DateFormat(
      shortDatePattern(AppLanguage.fr),
      dateLocale(AppLanguage.fr),
    ).format(d);
    expect(long, 'jeudi 17 décembre');
    expect(month, 'décembre 2026');
    expect(short, contains('17'));
    for (final s in [long, month, short]) {
      expect(s, isNot(contains(' de ')));
    }
  });

  test('padrões de data em italiano não levam "de"', () async {
    await initializeDateFormatting('it');
    final d = DateTime(2026, 12, 17);
    String fmt(String Function(AppLanguage) p) =>
        DateFormat(p(AppLanguage.it), dateLocale(AppLanguage.it)).format(d);
    expect(fmt(longDatePattern), 'giovedì 17 dicembre');
    expect(fmt(monthYearPattern), 'dicembre 2026');
    for (final s in [
      fmt(longDatePattern),
      fmt(monthYearPattern),
      fmt(shortDatePattern),
    ]) {
      expect(s, isNot(contains(' de ')));
    }
  });

  test('padrões de data em polonês não levam "de"', () async {
    await initializeDateFormatting('pl');
    final d = DateTime(2026, 12, 17);
    String fmt(String Function(AppLanguage) p) =>
        DateFormat(p(AppLanguage.pl), dateLocale(AppLanguage.pl)).format(d);
    expect(fmt(longDatePattern), 'czwartek, 17 grudnia');
    expect(fmt(monthYearPattern), 'grudzień 2026');
    for (final s in [
      fmt(longDatePattern),
      fmt(monthYearPattern),
      fmt(shortDatePattern),
    ]) {
      expect(s, isNot(contains(' de ')));
    }
  });

  test('padrões de data em alemão levam ponto e não levam "de"', () async {
    await initializeDateFormatting('de');
    final d = DateTime(2026, 12, 17);
    String fmt(String Function(AppLanguage) p) =>
        DateFormat(p(AppLanguage.de), dateLocale(AppLanguage.de)).format(d);
    expect(fmt(longDatePattern), 'Donnerstag, 17. Dezember');
    expect(fmt(monthYearPattern), 'Dezember 2026');
    expect(fmt(shortDatePattern), 'Donnerstag, 17. Dezember');
    expect(fmt(shortDatePattern), isNot(contains('/')));
    expect(
      DateFormat('d. MMMM', 'de').format(DateTime(2027, 3, 10)),
      '10. März',
    );
    for (final s in [
      fmt(longDatePattern),
      fmt(monthYearPattern),
      fmt(shortDatePattern),
    ]) {
      expect(s, isNot(contains(' de ')));
    }
  });

  testWidgets('datas em pt_PT formatam sem erro com o app em ptPT', (t) async {
    await pumpApp(t, prefs: {'pref.language': 'ptPT'});
    ProviderScope.containerOf(t.element(find.byType(RosarioVivoApp)));
    final s = DateFormat(
      longDatePattern(AppLanguage.ptPT),
      dateLocale(AppLanguage.ptPT),
    ).format(DateTime(2027, 5, 2));
    expect(s, contains('maio'));
    expect(s, contains('domingo'));
  });
}
