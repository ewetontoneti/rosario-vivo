import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/link_port.dart';
import 'package:rosario_vivo/core/router.dart';
import 'package:rosario_vivo/core/site.dart';
import 'package:rosario_vivo/features/offering/offering.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_billing.dart';
import '../../helpers/fake_link_port.dart';

Future<void> open(WidgetTester t) async {
  ProviderScope.containerOf(
    t.element(find.byType(Scaffold).first),
  ).read(routerProvider).push('/eu/oferta');
  await t.pumpAndSettle();
}

void main() {
  testWidgets('quatro_valores_na_ordem', (t) async {
    await pumpApp(t, billing: FakeBilling());
    await open(t);
    expect(
      find.text(
        'O Rosário Vivo é grátis, sem anúncio e sem cadastro, para todos. '
        'Se ele te ajuda a rezar, você pode ajudar com uma oferta de R\$ 5 a '
        'R\$ 50, quantas vezes quiser.',
      ),
      findsOneWidget,
    );
    final ys = [
      for (final p in ['5', '10', '20', '50'])
        t.getTopLeft(find.text('R\$ $p,00')).dy,
    ];
    expect(ys, [...ys]..sort());
    expect(ys.toSet().length, 4);
  });

  testWidgets('comprar_agradece_e_pode_repetir', (t) async {
    final billing = FakeBilling();
    await pumpApp(t, billing: billing);
    await open(t);
    await t.tap(find.text(r'R$ 10,00'));
    await t.pumpAndSettle();
    expect(find.text('Deus lhe pague pela oferta!'), findsOneWidget);
    await t.tap(find.text(r'R$ 50,00'));
    await t.pumpAndSettle();
    expect(billing.boughtTips, [TipAmount.ten, TipAmount.fifty]);
  });

  testWidgets('loja_vazia_mostra_aviso_e_tenta_de_novo', (t) async {
    final billing = FakeBilling(storeDown: true);
    await pumpApp(t, billing: billing);
    await open(t);
    expect(
      find.text(
        'Não foi possível falar com a loja agora. '
        'Confira a internet e tente de novo.',
      ),
      findsOneWidget,
    );
    billing.storeDown = false;
    await t.tap(find.text('Tentar de novo'));
    await t.pumpAndSettle();
    expect(find.text(r'R$ 5,00'), findsOneWidget);
  });

  testWidgets('termos_e_privacidade_abrem_o_site', (t) async {
    final link = FakeLinkPort();
    await pumpApp(
      t,
      billing: FakeBilling(),
      extra: [linkPortProvider.overrideWithValue(link)],
    );
    await open(t);
    await t.scrollUntilVisible(find.text('Termos de uso'), 300);
    await t.tap(find.text('Termos de uso'));
    await t.pumpAndSettle();
    await t.tap(find.text('Política de privacidade'));
    await t.pumpAndSettle();
    expect(link.opened, [
      Uri.parse('$kSiteUrl/termos.html'),
      Uri.parse('$kSiteUrl/privacidade.html'),
    ]);
  });

  testWidgets('termos_e_privacidade_em_espanhol_abrem_as_paginas_es', (
    t,
  ) async {
    final link = FakeLinkPort();
    await pumpApp(
      t,
      prefs: {'pref.language': 'es'},
      billing: FakeBilling(),
      extra: [linkPortProvider.overrideWithValue(link)],
    );
    await open(t);
    await t.scrollUntilVisible(find.text('Términos de uso'), 300);
    await t.tap(find.text('Términos de uso'));
    await t.pumpAndSettle();
    await t.tap(find.text('Política de privacidad'));
    await t.pumpAndSettle();
    expect(link.opened, [
      Uri.parse('$kSiteUrl/terminos.html'),
      Uri.parse('$kSiteUrl/privacidad.html'),
    ]);
  });

  testWidgets('termos_e_privacidade_em_italiano_abrem_as_paginas_it', (
    t,
  ) async {
    final link = FakeLinkPort();
    await pumpApp(
      t,
      prefs: {'pref.language': 'it'},
      billing: FakeBilling(),
      extra: [linkPortProvider.overrideWithValue(link)],
    );
    await open(t);
    await t.scrollUntilVisible(find.text("Termini d'uso"), 300);
    await t.tap(find.text("Termini d'uso"));
    await t.pumpAndSettle();
    await t.tap(find.text('Informativa sulla privacy'));
    await t.pumpAndSettle();
    expect(link.opened, [
      Uri.parse('$kSiteUrl/termini.html'),
      Uri.parse('$kSiteUrl/informativa-privacy.html'),
    ]);
  });

  testWidgets('termos_e_privacidade_em_polones_abrem_as_paginas_pl', (t) async {
    final link = FakeLinkPort();
    await pumpApp(
      t,
      prefs: {'pref.language': 'pl'},
      billing: FakeBilling(),
      extra: [linkPortProvider.overrideWithValue(link)],
    );
    await open(t);
    await t.scrollUntilVisible(find.text("Regulamin"), 300);
    await t.tap(find.text("Regulamin"));
    await t.pumpAndSettle();
    await t.tap(find.text('Polityka prywatności'));
    await t.pumpAndSettle();
    expect(link.opened, [
      Uri.parse('$kSiteUrl/regulamin.html'),
      Uri.parse('$kSiteUrl/polityka-prywatnosci.html'),
    ]);
  });

  testWidgets('termos_e_privacidade_em_alemao_abrem_as_paginas_de', (t) async {
    final link = FakeLinkPort();
    await pumpApp(
      t,
      prefs: {'pref.language': 'de'},
      billing: FakeBilling(),
      extra: [linkPortProvider.overrideWithValue(link)],
    );
    await open(t);
    await t.scrollUntilVisible(find.text("Nutzungsbedingungen"), 300);
    await t.tap(find.text("Nutzungsbedingungen"));
    await t.pumpAndSettle();
    await t.tap(find.text('Datenschutzerklärung'));
    await t.pumpAndSettle();
    expect(link.opened, [
      Uri.parse('$kSiteUrl/nutzungsbedingungen.html'),
      Uri.parse('$kSiteUrl/datenschutz.html'),
    ]);
  });

  testWidgets('letra_grande_rola_sem_estourar', (t) async {
    await pumpApp(t, prefs: {'display.textScale': 2.0}, billing: FakeBilling());
    await open(t);
    await t.scrollUntilVisible(find.text(r'R$ 50,00'), 300);
    expect(t.takeException(), isNull);
  });

  testWidgets('aba_eu_sem_cadeado_e_sem_oferta', (t) async {
    await pumpApp(t);
    await t.tap(find.text('Eu').last);
    await t.pumpAndSettle();
    expect(find.text('Seja Apoiador'), findsNothing);
    expect(find.text('Fazer uma oferta'), findsNothing);
    expect(find.byIcon(Icons.lock_outline), findsNothing);
  });
}
