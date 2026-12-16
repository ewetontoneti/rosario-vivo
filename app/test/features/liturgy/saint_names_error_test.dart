import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_card.dart';

import '../../helpers/app_harness.dart';

void main() {
  testWidgets('nomes dos santos com defeito: o cartão não fica em branco', (
    t,
  ) async {
    await pumpApp(
      t,
      prefs: {'pref.language': 'es'},
      assetLoader: (key) async {
        if (key.endsWith('santoral_nombres.json')) {
          throw StateError('arquivo com defeito');
        }
        return File(key).readAsStringSync();
      },
    );
    final card = find.byType(LiturgyCard);
    expect(card, findsOneWidget);
    expect(
      find.descendant(of: card, matching: find.byType(Card)),
      findsOneWidget,
    );
    expect(
      find.descendant(of: card, matching: find.textContaining('Adviento')),
      findsWidgets,
    );
  });
}
