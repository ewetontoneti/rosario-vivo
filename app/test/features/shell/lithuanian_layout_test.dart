import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/app.dart';
import 'package:rosario_vivo/core/router.dart';

import '../../helpers/app_harness.dart';

const _routes = [
  '/hoje',
  '/hoje/mes/2026-12',
  '/terco',
  '/terco/rezar',
  '/terco/concluido',
  '/terco/ajustes',
  '/oracoes',
  '/oracoes/novenas',
  '/oracoes/oracao/ave_maria',
  '/oracoes/oracao/ladainha_nossa_senhora',
  '/ofertar',
  '/eu',
  '/eu/lembretes',
  '/eu/plano-de-vida',
];

void main() {
  for (final route in _routes) {
    testWidgets('lithuanian_no_overflow_small_screen $route', (t) async {
      t.view.physicalSize = const Size(320, 640);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await pumpApp(
        t,
        prefs: {
          'pref.language': 'lt',
          'pref.calendarCountry': 'LT',
          'display.textScale': 1.3,
        },
      );
      ProviderScope.containerOf(
        t.element(find.byType(RosarioVivoApp)),
      ).read(routerProvider).go(route);
      await t.pumpAndSettle();
      expect(t.takeException(), isNull, reason: route);
    });
  }
}
