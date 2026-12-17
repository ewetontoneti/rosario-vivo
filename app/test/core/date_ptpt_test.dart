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
