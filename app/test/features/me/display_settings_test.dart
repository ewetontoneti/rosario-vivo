import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/me/display_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/app_harness.dart';

void main() {
  test(
    'escala da letra fica entre 0.9 e 2.0 em passos de 0.1 e é gravada',
    () async {
      final c = ProviderContainer(overrides: await testOverrides());
      addTearDown(c.dispose);
      final prefs = await SharedPreferences.getInstance();
      c.read(displaySettingsProvider.notifier).setTextScale(2.7);
      expect(c.read(displaySettingsProvider).textScale, 2.0);
      c.read(displaySettingsProvider.notifier).setTextScale(0.3);
      expect(c.read(displaySettingsProvider).textScale, 0.9);
      c.read(displaySettingsProvider.notifier).setTextScale(1.23);
      expect(c.read(displaySettingsProvider).textScale, 1.2);
      expect(prefs.getDouble('display.textScale'), 1.2);
    },
  );

  test('lê o que estava gravado', () async {
    final c = ProviderContainer(
      overrides: await testOverrides(
        prefs: {'display.textScale': 1.5, 'display.theme': 'sepia'},
      ),
    );
    addTearDown(c.dispose);
    expect(c.read(displaySettingsProvider).textScale, 1.5);
    expect(c.read(displaySettingsProvider).theme, AppThemeChoice.sepia);
  });

  testWidgets('aba Eu muda a letra com A− e A+ e o tema', (t) async {
    await pumpApp(t);
    await t.tap(find.text('Eu').last);
    await t.pumpAndSettle();
    final plus = find.byTooltip('Aumentar a letra');
    for (var i = 0; i < 3; i++) {
      await t.tap(plus);
      await t.pumpAndSettle();
    }
    final ctx = t.element(find.text('Escuro'));
    expect(MediaQuery.textScalerOf(ctx).scale(10), closeTo(13, 0.01));
    await t.tap(find.byTooltip('Diminuir a letra'));
    await t.pumpAndSettle();
    expect(
      MediaQuery.textScalerOf(t.element(find.text('Escuro'))).scale(10),
      closeTo(12, 0.01),
    );
    expect(
      find.text('Ave Maria, cheia de graça, o Senhor é convosco.'),
      findsOneWidget,
    );
    await t.tap(find.text('Escuro'));
    await t.pumpAndSettle();
    expect(
      Theme.of(t.element(find.text('Escuro'))).brightness,
      Brightness.dark,
    );
  });
}
