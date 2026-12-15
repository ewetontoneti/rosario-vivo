import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/assets.dart';
import 'package:rosario_vivo/features/rosary/mystery_picture.dart';
import 'package:rosario_vivo/features/rosary/rosary_content.dart';
import 'package:rosario_vivo/l10n/app_localizations.dart';

import '../../helpers/app_harness.dart';

String session(String set, int index) =>
    '{"kind":"terco","set":"$set","options":{},"index":$index}';

Future<void> openPrayer(WidgetTester t) async {
  await t.tap(find.text('Terço').last);
  await t.pumpAndSettle();
  await t.tap(find.text('Continuar o terço'));
  await t.pumpAndSettle();
}

/// Pacote de arquivos que sempre falha: simula pintura que não carrega.
class _FailingBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) => Future.error(Exception('sem imagem'));
}

Future<void> pumpPicture(
  WidgetTester t, {
  AssetBundle? bundle,
  double textScale = 1,
}) async {
  t.view.physicalSize = const Size(360, 640);
  t.view.devicePixelRatio = 1;
  addTearDown(t.view.reset);
  Widget child = Scaffold(
    body: SingleChildScrollView(
      child: MysteryPicture(set: MysterySet.gozosos, number: 1),
    ),
  );
  if (bundle != null) {
    child = DefaultAssetBundle(bundle: bundle, child: child);
  }
  await t.pumpWidget(
    ProviderScope(
      overrides: [
        assetTextLoaderProvider.overrideWithValue(
          (key) => Future.sync(() => File(key).readAsStringSync()),
        ),
      ],
      child: MediaQuery(
        data: MediaQueryData(
          size: const Size(360, 640),
          textScaler: TextScaler.linear(textScale),
        ),
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: child,
        ),
      ),
    ),
  );
  await t.pumpAndSettle();
}

void main() {
  testWidgets('mostra_pintura_e_credito', (t) async {
    await pumpApp(t, prefs: {'terco.sessao': session('gozosos', 8)});
    await openPrayer(t);
    final images = t
        .widgetList<Image>(find.byType(Image))
        .where(
          (i) =>
              i.image is AssetImage &&
              (i.image as AssetImage).assetName == 'assets/arte/gozosos_1.jpg',
        );
    expect(images, hasLength(1));
    expect(find.text('Fra Angelico, c. 1425-1426'), findsOneWidget);
    expect(find.bySemanticsLabel('A Anunciação'), findsWidgets);
  });

  testWidgets('escondida_no_modo_igreja', (t) async {
    await pumpApp(
      t,
      prefs: {'terco.sessao': session('gozosos', 8), 'terco.modoIgreja': true},
    );
    await openPrayer(t);
    expect(find.text('1º Mistério Gozoso'), findsWidgets);
    expect(find.byType(MysteryPicture), findsNothing);
    expect(find.text('Fra Angelico, c. 1425-1426'), findsNothing);
  });

  testWidgets('mystery_picture_letra_grande', (t) async {
    await pumpPicture(t, textScale: 2);
    expect(t.takeException(), isNull);
    expect(find.text('Fra Angelico, c. 1425-1426'), findsOneWidget);
  });

  testWidgets('pintura_com_erro_mostra_vinheta', (t) async {
    await pumpPicture(t, bundle: _FailingBundle());
    expect(find.byKey(const Key('mystery-vignette')), findsOneWidget);
  });

  testWidgets('tocar_pintura_abre_tela_cheia', (t) async {
    await pumpPicture(t);
    await t.tap(find.byKey(const Key('mystery-picture')));
    await t.pumpAndSettle();
    expect(find.byType(Dialog), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(Dialog),
        matching: find.text('A Anunciação'),
      ),
      findsWidgets,
    );
    expect(find.text('Fra Angelico'), findsOneWidget);
    expect(find.text('Domínio público'), findsOneWidget);
    // Garante que o arquivo de créditos é o real.
    final map = jsonDecode(
      File('assets/arte/creditos.json').readAsStringSync(),
    );
    expect(map['gozosos_1']['autor'], 'Fra Angelico');
  });
}
