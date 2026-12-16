import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../helpers/app_harness.dart';

const aviso = 'Não foi possível abrir este conteúdo.';

/// Lê os arquivos reais, mas [broken] falha enquanto estiver na lista.
Future<String> Function(String) loaderFailing(Set<String> broken) =>
    (key) => Future.sync(() {
      if (broken.contains(key)) throw const FormatException('json quebrado');
      return File(key).readAsStringSync();
    });

Future<void> go(WidgetTester t, String route) async {
  GoRouter.of(t.element(find.byType(Scaffold).last)).go(route);
  await t.pumpAndSettle();
}

void main() {
  testWidgets('terço que não carrega: aviso e Tentar de novo', (t) async {
    final broken = {'assets/conteudo/terco.json'};
    await pumpApp(t, assetLoader: loaderFailing(broken));
    await t.tap(find.text('Terço').last);
    await t.pumpAndSettle();
    expect(find.textContaining(aviso), findsOneWidget);
    broken.clear();
    await t.tap(find.text('Tentar de novo'));
    await t.pumpAndSettle();
    expect(find.textContaining(aviso), findsNothing);
    expect(find.text('Rezar o terço'), findsOneWidget);
  });

  testWidgets('oração do terço sem textos: aviso e botão Fechar', (t) async {
    await pumpApp(
      t,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"gozosos","options":{},"index":3}',
      },
      assetLoader: loaderFailing({'assets/conteudo/terco.json'}),
    );
    await go(t, '/terco/rezar');
    expect(find.textContaining(aviso), findsOneWidget);
    await t.tap(find.byTooltip('Fechar'));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('tap-next')), findsNothing);
  });

  testWidgets('oração do terço sem sessão tem botão Fechar', (t) async {
    await pumpApp(t);
    await go(t, '/terco/rezar');
    expect(find.byTooltip('Fechar'), findsOneWidget);
  });

  testWidgets('orações que não carregam: aviso', (t) async {
    await pumpApp(
      t,
      assetLoader: loaderFailing({'assets/conteudo/oracoes.json'}),
    );
    await t.tap(find.text('Orações').last);
    await t.pumpAndSettle();
    expect(find.textContaining(aviso), findsOneWidget);
  });

  testWidgets('novenas que não carregam: aviso na lista e na novena', (
    t,
  ) async {
    await pumpApp(
      t,
      assetLoader: loaderFailing({'assets/conteudo/novenas.json'}),
    );
    await go(t, '/oracoes/novenas');
    expect(find.textContaining(aviso), findsOneWidget);
    await go(t, '/oracoes/novenas/santo_antonio');
    expect(find.textContaining(aviso), findsOneWidget);
    expect(find.text('Novena não encontrada.'), findsNothing);
  });
}
