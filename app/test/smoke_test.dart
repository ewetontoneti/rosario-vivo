import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/rosary/rosary_home_screen.dart';

import 'helpers/app_harness.dart';

void main() {
  testWidgets('abre na aba Hoje com as 4 abas', (t) async {
    await pumpApp(t);
    for (final tab in ['Hoje', 'Terço', 'Orações', 'Eu']) {
      expect(find.text(tab), findsWidgets);
    }
    await t.tap(find.text('Terço').last);
    await t.pumpAndSettle();
    expect(find.byType(RosaryHomeScreen), findsOneWidget);
  });
}
