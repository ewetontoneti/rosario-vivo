import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';

import '../../helpers/app_harness.dart';

void main() {
  test(
    'nomes_pt cobre todo o próprio dos 21 países em espanhol e dos 16 em inglês',
    () {
      final names =
          (jsonDecode(
                    File(
                      'assets/conteudo/calendarios/nomes_pt.json',
                    ).readAsStringSync(),
                  )
                  as Map<String, dynamic>)
              .cast<String, String>();
      var total = 0;
      for (final f
          in Directory('assets/conteudo/calendarios')
              .listSync()
              .whereType<File>()
              .where((f) => RegExp(r'[/\\][A-Z]{2}\.json$').hasMatch(f.path))
              // TODO(fr) Tarefa 2: teste equivalente com os nomes em francês.
              // Os países só de língua francesa não aparecem em português.
              .where(
                (f) => !kFrenchCountries
                    .difference(kEnglishCountries)
                    .any(
                      (c) =>
                          f.path.endsWith('${Platform.pathSeparator}$c.json'),
                    ),
              )
              // Os 7 países de língua portuguesa têm os nomes no próprio JSON.
              .where(
                (f) => !kPortugueseCountries.any(
                  (c) => f.path.endsWith('${Platform.pathSeparator}$c.json'),
                ),
              )) {
        final j = jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;
        for (final e in (j['propio'] as List)) {
          total++;
          final k = '${j['codigo']}.${e['id']}';
          expect(names[k], isNotNull, reason: k);
        }
      }
      expect(names.length, total);
    },
  );

  test('PtLabels usa o nome em português do país antes do fallback', () {
    const l = PtLabels({
      'AR.our_lady_of_lujan': 'Nossa Senhora de Luján',
    }, 'AR');
    expect(
      l.saint('our_lady_of_lujan', 'Nuestra Señora de Luján'),
      'Nossa Senhora de Luján',
    );
    expect(l.saint('outra', 'Nome'), 'Nome');
    const br = PtLabels({'AR.our_lady_of_lujan': 'X'}, 'BR');
    expect(br.saint('our_lady_of_lujan', 'Fallback'), 'Fallback');
    expect(const PtLabels().cacheId, 'PtLabels');
  });

  test(
    'app em português com calendário da Argentina mostra Luján em português',
    () async {
      final c = ProviderContainer(
        overrides: await testOverrides(prefs: {'pref.calendarCountry': 'AR'}),
      );
      addTearDown(c.dispose);
      await c.read(santoralProvider.future);
      await c.read(rulesByCodeProvider.future);
      await c.read(ptNamesProvider.future);
      final day = c.read(liturgicalDayProvider('2027-05-08'));
      expect(day, isNotNull);
      expect(day!.main.name, startsWith('Nossa Senhora de Luján'));
    },
  );

  test('sem o arquivo de nomes o calendário continua funcionando', () async {
    final c = ProviderContainer(
      overrides: await testOverrides(
        prefs: {'pref.calendarCountry': 'AR'},
        assetLoader: (key) async {
          if (key.endsWith('nomes_pt.json')) throw StateError('sem arquivo');
          return File(key).readAsStringSync();
        },
      ),
    );
    addTearDown(c.dispose);
    await c.read(santoralProvider.future);
    await c.read(rulesByCodeProvider.future);
    await c.read(ptNamesProvider.future);
    final day = c.read(liturgicalDayProvider('2027-05-08'));
    expect(day!.main.name, startsWith('Nuestra Señora de Luján'));
  });
}
