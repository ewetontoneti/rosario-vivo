import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_card.dart';
import 'package:flutter/material.dart';

import '../../helpers/app_harness.dart';

/// Em francês há espaço (sem quebra) antes dos dois-pontos; nos outros idiomas não.
void main() {
  Future<List<String>> leituras(WidgetTester t, String lang) async {
    await pumpApp(
      t,
      prefs: {'pref.language': lang},
      assetLoader: (key) async => File(key).readAsStringSync(),
    );
    final card = find.byType(LiturgyCard);
    return [
      for (final w in t.widgetList<Text>(
        find.descendant(of: card, matching: find.byType(Text)),
      ))
        if (w.data != null) w.data!,
    ];
  }

  testWidgets('fr: dois-pontos das leituras com espaço sem quebra', (t) async {
    final textos = await leituras(t, 'fr');
    expect(textos.any((s) => s.startsWith('Évangile : ')), isTrue);
  });
  testWidgets('en: dois-pontos das leituras colados', (t) async {
    final textos = await leituras(t, 'en');
    expect(textos.any((s) => s.startsWith('Gospel: ')), isTrue);
  });
}
