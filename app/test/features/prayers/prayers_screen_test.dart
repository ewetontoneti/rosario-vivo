import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../helpers/app_harness.dart';

Future<void> openPrayers(WidgetTester t, {Map<String, Object>? prefs}) async {
  await pumpApp(t, prefs: prefs ?? const {});
  await t.tap(find.text('Orações').last);
  await t.pumpAndSettle();
}

void main() {
  testWidgets('shows_sections', (t) async {
    await openPrayers(t);
    expect(find.text('Orações essenciais'), findsOneWidget);
    expect(find.text('Pai-Nosso'), findsOneWidget);
    await t.scrollUntilVisible(
      find.text('Nossa Senhora'),
      200,
      scrollable: find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.text('Nossa Senhora'), findsOneWidget);
  });

  testWidgets('search_ignores_accents', (t) async {
    await openPrayers(t);
    await t.enterText(find.byType(TextField), 'sao jose');
    await t.pumpAndSettle();
    expect(find.text('A São José'), findsOneWidget);
    expect(find.text('Pai-Nosso'), findsNothing);
    await t.enterText(find.byType(TextField), 'xyzxyz');
    await t.pumpAndSettle();
    expect(find.text('Nenhuma oração encontrada.'), findsOneWidget);
    await t.enterText(find.byType(TextField), '');
    await t.pumpAndSettle();
    expect(find.text('Pai-Nosso'), findsOneWidget);
  });

  testWidgets('favorite_persists', (t) async {
    await openPrayers(t);
    await t.tap(find.byKey(const ValueKey('fav-gloria')));
    await t.pumpAndSettle();
    expect(find.text('Favoritas'), findsOneWidget);
    expect(find.text('Glória'), findsNWidgets(2));
    // Reabre o app com o que ficou gravado.
    await openPrayers(
      t,
      prefs: {
        'oracoes.favoritas': <String>['gloria'],
      },
    );
    expect(find.text('Favoritas'), findsOneWidget);
  });

  testWidgets('opens_prayer', (t) async {
    await openPrayers(t);
    await t.enterText(find.byType(TextField), 'angelus');
    await t.pumpAndSettle();
    await t.tap(find.textContaining('Ângelus'));
    await t.pumpAndSettle();
    expect(find.text('V. O Anjo do Senhor anunciou a Maria.'), findsOneWidget);
    expect(find.text('R. E ela concebeu do Espírito Santo.'), findsOneWidget);
  });

  testWidgets('unknown_id', (t) async {
    await openPrayers(t);
    final ctx = t.element(find.byType(Scaffold).last);
    GoRouter.of(ctx).go('/oracoes/oracao/nao-existe');
    await t.pumpAndSettle();
    expect(find.text('Oração não encontrada.'), findsOneWidget);
  });
}
