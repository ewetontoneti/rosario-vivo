import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/core/prefs.dart';
import 'package:rosario_vivo/features/prayers/prayers_content.dart';
import 'package:rosario_vivo/features/rosary/rosary_content.dart';

import '../../helpers/app_harness.dart';

void main() {
  test('trocar o idioma em execução recarrega terço e orações', () async {
    final c = ProviderContainer(overrides: await testOverrides());
    addTearDown(c.dispose);
    final prefs = c.read(sharedPreferencesProvider);

    expect(c.read(appLanguageProvider), AppLanguage.pt);
    var rosary = await c.read(rosaryContentProvider.future);
    var book = await c.read(prayerBookProvider.future);
    expect(rosary.prayer('ave_maria').text, startsWith('Ave Maria'));
    expect(book.byId['ave_maria']!.text, startsWith('Ave Maria'));

    await prefs.setString('pref.language', 'es');
    c.invalidate(appLanguageProvider);
    expect(c.read(appLanguageProvider), AppLanguage.es);
    rosary = await c.read(rosaryContentProvider.future);
    book = await c.read(prayerBookProvider.future);
    expect(rosary.prayer('ave_maria').text, startsWith('Dios te salve'));
    expect(book.byId['ave_maria']!.text, startsWith('Dios te salve'));

    await prefs.setString('pref.language', 'pt');
    c.invalidate(appLanguageProvider);
    rosary = await c.read(rosaryContentProvider.future);
    expect(rosary.prayer('ave_maria').text, startsWith('Ave Maria'));
  });
}
