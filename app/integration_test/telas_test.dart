// Fotos das telas para a vitrine das lojas. Roda num celular virtual no
// GitHub (.github/workflows/telas-loja.yml), com o app de verdade (textos,
// pinturas e fontes reais) e dados de exemplo. Não faz parte da suíte comum.
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:rosario_vivo/app.dart';
import 'package:rosario_vivo/core/brightness_port.dart';
import 'package:rosario_vivo/core/clock.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/core/prefs.dart';
import 'package:rosario_vivo/core/router.dart';
import 'package:rosario_vivo/features/home_widget/widget_sync.dart';
import 'package:rosario_vivo/features/offering/offering_providers.dart';
import 'package:rosario_vivo/features/reminders/notifier_port.dart';
import 'package:rosario_vivo/features/rosary/rosary_script.dart';
import 'package:rosario_vivo/features/rosary/rosary_session.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tzdata;

import '../test/helpers/fake_billing.dart';
import '../test/helpers/fake_brightness.dart';
import '../test/helpers/fake_home_widget.dart';
import '../test/helpers/fake_notifier.dart';
import '../test/helpers/fixed_clock.dart';

/// Idioma das fotos: `pt` (padrão), `es`, `en`, `ptPT`, `fr`, `it`, `pl` ou `de`. Vem de --dart-define=IDIOMA=es.
const idioma = String.fromEnvironment('IDIOMA', defaultValue: 'pt');

late final IntegrationTestWidgetsFlutterBinding binding;

/// Sexta, 18/12/2026, de manhã: Advento, terço doloroso e o 3º dia da
/// Novena de Natal.
final hoje = DateTime(2026, 12, 18, 8, 30);

/// Deixa a tela assentar sem exigir que tudo pare.
Future<void> settle(WidgetTester t, [int ms = 2500]) async {
  for (var i = 0; i < ms ~/ 100; i++) {
    await t.pump(const Duration(milliseconds: 100));
  }
}

Future<void> shot(WidgetTester t, String name) async {
  await settle(t);
  await binding.takeScreenshot(name);
}

String dia(int d) => '2026-12-${d.toString().padLeft(2, '0')}';

void main() {
  binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('telas da loja', (t) async {
    tzdata.initializeTimeZones();
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (idioma == 'es') {
      // App em espanhol, com o calendário do México (as fotos usam o Natal).
      await prefs.setString('pref.language', 'es');
      await prefs.setString('pref.calendarCountry', 'MX');
    } else if (idioma == 'en') {
      // App em inglês, com o calendário dos EUA (as fotos usam o Natal).
      await prefs.setString('pref.language', 'en');
      await prefs.setString('pref.calendarCountry', 'US');
    } else if (idioma == 'ptPT') {
      // App em português de Portugal, com o calendário de Portugal.
      await prefs.setString('pref.language', 'ptPT');
      await prefs.setString('pref.calendarCountry', 'PT');
    } else if (idioma == 'fr') {
      // App em francês, com o calendário da França.
      await prefs.setString('pref.language', 'fr');
      await prefs.setString('pref.calendarCountry', 'FR');
    } else if (idioma == 'it') {
      // App em italiano, com o calendário da Itália.
      await prefs.setString('pref.language', 'it');
      await prefs.setString('pref.calendarCountry', 'IT');
    } else if (idioma == 'pl') {
      // App em polonês, com o calendário da Polônia.
      await prefs.setString('pref.language', 'pl');
      await prefs.setString('pref.calendarCountry', 'PL');
    } else if (idioma == 'de') {
      // App em alemão, com o calendário da Alemanha.
      await prefs.setString('pref.language', 'de');
      await prefs.setString('pref.calendarCountry', 'DE');
    } else if (kIdiomasNovos[idioma] case final novo?) {
      // Plano 13: o idioma novo com o calendário do 1º país da lista dele
      // (idiomas/idioma_<código>.dart).
      await prefs.setString('pref.language', idioma);
      await prefs.setString('pref.calendarCountry', novo.countries.first);
    }
    // Plano de Vida: terço em quase todos os dias de dezembro e a novena
    // desde o dia 16.
    final vida = <String, List<String>>{
      for (var d = 1; d <= 17; d++)
        if (d != 6 && d != 11) dia(d): ['terco', if (d >= 16) 'novena'],
    };
    await prefs.setString('vida.dias', jsonEncode(vida));
    await prefs.setString('novena.andamento', 'natal|2|${dia(17)}');

    final container = ProviderContainer(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        clockProvider.overrideWithValue(FixedClock(hoje)),
        notifierProvider.overrideWithValue(FakeNotifier(granted: true)),
        billingProvider.overrideWithValue(
          FakeBilling(
            tipList: switch (idioma) {
              'pt' => null,
              'ptPT' || 'fr' || 'it' || 'de' => FakeBilling.euroTips,
              'pl' => FakeBilling.zlotyTips,
              // Plano 13: preços de exemplo de cada idioma novo (um por linha,
              // com um comentário entre eles, para não dar conflito).
              // id
              'id' => FakeBilling.dollarTips,
              // vi
              'vi' => FakeBilling.dollarTips,
              // ko
              'ko' => FakeBilling.dollarTips,
              // hu
              'hu' => FakeBilling.dollarTips,
              // nl
              'nl' => FakeBilling.dollarTips,
              // hr
              'hr' => FakeBilling.dollarTips,
              // sk
              'sk' => FakeBilling.dollarTips,
              // lt
              'lt' => FakeBilling.dollarTips,
              _ => FakeBilling.dollarTips,
            },
          ),
        ),
        homeWidgetPortProvider.overrideWithValue(FakeHomeWidget()),
        brightnessProvider.overrideWithValue(FakeBrightness()),
      ],
    );
    addTearDown(container.dispose);

    await t.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const RosarioVivoApp(),
      ),
    );
    await settle(t, 4000);
    await binding.convertFlutterSurfaceToImage();
    final router = container.read(routerProvider);

    Future<void> go(String route) async {
      router.go(route);
      await settle(t);
    }

    // 1. Hoje: liturgia, santo, terço do dia e a novena em andamento.
    await go('/hoje');
    await shot(t, '01-hoje');

    // 2. Início do terço.
    await go('/terco');
    await shot(t, '02-terco');

    // 3. Rezando: 1º mistério doloroso com a pintura.
    final terco = container.read(rosarySessionProvider.notifier);
    terco.start(RosaryKind.terco, MysterySet.dolorosos);
    for (var i = 0; i < 8; i++) {
      terco.next();
    }
    await go('/terco/rezar');
    await shot(t, '03-pintura');
    await go('/hoje');

    // 4. Novenas.
    await go('/oracoes/novenas');
    await shot(t, '04-novenas');

    // 5. Um dia da Novena de Natal.
    await go('/oracoes/novenas/natal');
    await shot(t, '05-novena');

    // 6. Orações.
    await go('/oracoes');
    await shot(t, '06-oracoes');

    // 7. Ofertar (valores de exemplo, como na loja).
    await go('/ofertar');
    await shot(t, '07-ofertar');

    // 8. Plano de Vida.
    await go('/eu/plano-de-vida');
    await shot(t, '08-plano-de-vida');

    // 9. Calendário do mês.
    await go('/hoje/mes/2026-12');
    await shot(t, '09-mes');

    // 10. Eu (letra e tema).
    await go('/eu');
    await shot(t, '10-eu');

    // Evita aviso de widget sem uso no analisador.
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
