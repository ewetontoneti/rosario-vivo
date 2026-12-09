import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/rosary/prayer_screen.dart';

import '../../helpers/app_harness.dart';

void main() {
  testWidgets('aba Hoje mostra a data, o terço do dia e leva à oração', (
    t,
  ) async {
    await pumpApp(t);
    expect(find.text('Quarta-feira, 9 de dezembro'), findsOneWidget);
    expect(find.text('Terço de hoje'), findsOneWidget);
    expect(find.text('Mistérios Gloriosos'), findsOneWidget);
    expect(find.text('Continuar o terço'), findsNothing);
    await t.tap(find.text('Rezar o terço'));
    await t.pumpAndSettle();
    expect(find.byType(PrayerScreen), findsOneWidget);
  });

  testWidgets('aba Hoje mostra Continuar quando há terço em andamento', (
    t,
  ) async {
    await pumpApp(
      t,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"dolorosos","options":{},"index":11}',
      },
    );
    expect(find.text('Continuar o terço'), findsOneWidget);
    expect(find.text('1º Mistério Doloroso · 2ª Ave-Maria'), findsOneWidget);
  });
}
