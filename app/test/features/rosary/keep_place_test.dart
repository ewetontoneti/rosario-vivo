import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/app_harness.dart';
import 'rosary_home_test.dart' show openRosaryTab;

/// Começar outro terço ou recomeçar não pode apagar o lugar sem perguntar.
/// (Nos testes, hoje é quarta: terço do dia = Gloriosos.)
const _doloroso11 = {
  'terco.sessao': '{"kind":"terco","set":"dolorosos","options":{},"index":11}',
};
const _glorioso11 = {
  'terco.sessao': '{"kind":"terco","set":"gloriosos","options":{},"index":11}',
};
const _label = '1º Mistério Doloroso · 2ª Ave-Maria';

void main() {
  testWidgets('Hoje: Rezar outro terço pergunta; Cancelar mantém o lugar', (
    t,
  ) async {
    await pumpApp(t, prefs: _doloroso11);
    await t.tap(find.text('Rezar o terço'));
    await t.pumpAndSettle();
    expect(find.text('Começar outro terço?'), findsOneWidget);
    await t.tap(find.text('Cancelar'));
    await t.pumpAndSettle();
    expect(find.text('Continuar o terço'), findsOneWidget);
    expect(find.text(_label), findsOneWidget);
  });

  testWidgets('Hoje: confirmar Começar outro abre do Sinal da Cruz', (t) async {
    await pumpApp(t, prefs: _doloroso11);
    await t.tap(find.text('Rezar o terço'));
    await t.pumpAndSettle();
    await t.tap(find.text('Começar outro'));
    await t.pumpAndSettle();
    expect(find.text('Sinal da Cruz'), findsOneWidget);
  });

  testWidgets('Rezar o mesmo terço em andamento só continua, sem perguntar', (
    t,
  ) async {
    await pumpApp(t, prefs: _glorioso11);
    await t.tap(find.text('Rezar o terço'));
    await t.pumpAndSettle();
    expect(find.text('Começar outro terço?'), findsNothing);
    expect(find.text('1º Mistério Glorioso · 2ª Ave-Maria'), findsOneWidget);
  });

  testWidgets('aba Terço: Outros terços também pergunta', (t) async {
    await pumpApp(t, prefs: _glorioso11);
    await openRosaryTab(t);
    await t.tap(find.text('Mistérios Gozosos'));
    await t.pumpAndSettle();
    expect(find.text('Começar outro terço?'), findsOneWidget);
    await t.tap(find.text('Cancelar'));
    await t.pumpAndSettle();
    expect(find.text('1º Mistério Glorioso · 2ª Ave-Maria'), findsOneWidget);
  });

  testWidgets('Recomeçar pergunta antes de voltar ao início', (t) async {
    await pumpApp(t, prefs: _doloroso11);
    await t.tap(find.text('Recomeçar'));
    await t.pumpAndSettle();
    expect(find.text('Recomeçar do início?'), findsOneWidget);
    await t.tap(find.text('Cancelar'));
    await t.pumpAndSettle();
    expect(find.text(_label), findsOneWidget);
    await t.tap(find.text('Recomeçar'));
    await t.pumpAndSettle();
    await t.tap(find.widgetWithText(FilledButton, 'Recomeçar'));
    await t.pumpAndSettle();
    expect(find.text('Sinal da Cruz'), findsOneWidget);
  });
}
