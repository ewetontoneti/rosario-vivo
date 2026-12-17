import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:rosario_vivo/app.dart';
import 'package:rosario_vivo/core/locale_choice.dart';

import '../helpers/app_harness.dart';

void main() {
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
