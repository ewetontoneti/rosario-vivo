import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/rosary/rosary_done_screen.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_screen_awake.dart';

String session(String set, int index, {String kind = 'terco'}) =>
    '{"kind":"$kind","set":"$set","options":{},"index":$index}';

Future<void> openPrayer(WidgetTester t) async {
  await t.tap(find.text('Terço').last);
  await t.pumpAndSettle();
  await t.tap(find.text('Continuar o terço'));
  await t.pumpAndSettle();
}

Future<void> tapNext(WidgetTester t, [int n = 1]) async {
  for (var i = 0; i < n; i++) {
    await t.tap(find.byKey(const Key('tap-next')));
    await t.pump();
  }
  await t.pumpAndSettle();
}

void main() {
  testWidgets('tocar no meio da tela 80 vezes chega em "Terço concluído"', (
    t,
  ) async {
    await pumpApp(t);
    await t.tap(find.text('Terço').last);
    await t.pumpAndSettle();
    await t.tap(find.text('Rezar o terço'));
    await t.pumpAndSettle();
    await tapNext(t, 79);
    expect(find.text('Salve-Rainha'), findsOneWidget);
    await tapNext(t);
    expect(find.byType(RosaryDoneScreen), findsOneWidget);
    expect(find.text('Terço concluído'), findsOneWidget);
    expect(find.text('Que Nossa Senhora interceda por você.'), findsOneWidget);
  });

  testWidgets('passo de mistério mostra título e referência', (t) async {
    await pumpApp(t, prefs: {'terco.sessao': session('dolorosos', 8)});
    await openPrayer(t);
    expect(find.text('1º Mistério Doloroso'), findsWidgets);
    expect(
      find.text('A agonia de Jesus no Horto das Oliveiras'),
      findsOneWidget,
    );
    expect(find.text('Lc 22,39-46'), findsOneWidget);
  });

  testWidgets('contas: na 4ª Ave-Maria da 2ª dezena, 3 cheias e a 4ª atual', (
    t,
  ) async {
    // 8 (abertura) + 14 (1º mistério) + anúncio + PN + 3 Ave-Marias = 27
    await pumpApp(t, prefs: {'terco.sessao': session('gozosos', 27)});
    await openPrayer(t);
    expect(find.text('2º Mistério Gozoso · 4ª Ave-Maria'), findsOneWidget);
    for (var i = 1; i <= 3; i++) {
      expect(find.byKey(Key('bead-$i-done')), findsOneWidget);
    }
    expect(find.byKey(const Key('bead-4-current')), findsOneWidget);
    for (var i = 5; i <= 10; i++) {
      expect(find.byKey(Key('bead-$i-todo')), findsOneWidget);
    }
  });

  testWidgets('Voltar volta uma oração; o botão Voltar não avança', (t) async {
    await pumpApp(t, prefs: {'terco.sessao': session('gozosos', 3)});
    await openPrayer(t);
    expect(find.text('Pai-Nosso'), findsOneWidget);
    await t.tap(find.byTooltip('Voltar uma oração'));
    await t.pumpAndSettle();
    expect(find.text('Creio'), findsOneWidget);
  });

  testWidgets('fast_taps_at_end: toques rápidos no último passo', (t) async {
    await pumpApp(t, prefs: {'terco.sessao': session('gozosos', 79)});
    await openPrayer(t);
    for (var i = 0; i < 5; i++) {
      await t.tap(find.byKey(const Key('tap-next')), warnIfMissed: false);
    }
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
    expect(find.byType(RosaryDoneScreen), findsOneWidget);
  });

  testWidgets('prayer_screen_max_font: escala 2.0 em 360x640 sem estouro', (
    t,
  ) async {
    t.view.physicalSize = const Size(360, 640);
    t.view.devicePixelRatio = 1;
    addTearDown(t.view.reset);
    await pumpApp(
      t,
      prefs: {'display.textScale': 2.0, 'terco.sessao': session('gozosos', 2)},
    );
    await openPrayer(t);
    expect(t.takeException(), isNull);
    expect(find.text('Creio'), findsOneWidget);
    await t.drag(find.byKey(const Key('prayer-scroll')), const Offset(0, -400));
    await t.pumpAndSettle();
    expect(t.takeException(), isNull);
  });

  testWidgets('área de toque tem rótulo para o leitor de tela', (t) async {
    final h = t.ensureSemantics();
    await pumpApp(t, prefs: {'terco.sessao': session('gozosos', 0)});
    await openPrayer(t);
    expect(
      find.bySemanticsLabel('Toque para a próxima oração'),
      findsOneWidget,
    );
    h.dispose();
  });

  testWidgets('tela acesa ligada ao entrar e desligada ao sair', (t) async {
    final awake = FakeScreenAwake();
    await pumpApp(
      t,
      awake: awake,
      prefs: {'terco.sessao': session('gozosos', 0)},
    );
    await openPrayer(t);
    expect(awake.on, isTrue);
    await t.tap(find.byTooltip('Fechar'));
    await t.pumpAndSettle();
    expect(awake.on, isFalse);
  });

  testWidgets('concluído: Voltar ao início limpa; Rezar de novo recomeça', (
    t,
  ) async {
    await pumpApp(t, prefs: {'terco.sessao': session('gozosos', 79)});
    await openPrayer(t);
    await tapNext(t);
    await t.tap(find.text('Rezar de novo'));
    await t.pumpAndSettle();
    expect(find.text('Sinal da Cruz'), findsOneWidget);
    await tapNext(t, 80);
    await t.tap(find.text('Voltar ao início'));
    await t.pumpAndSettle();
    expect(find.text('Continuar o terço'), findsNothing);
    expect(find.text('Terço de hoje'), findsOneWidget);
  });
}
