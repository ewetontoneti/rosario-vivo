import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_brightness.dart';

const _session = '{"kind":"terco","set":"gozosos","options":{},"index":4}';

Future<void> openPrayer(WidgetTester t) async {
  await t.tap(find.text('Terço').last);
  await t.pumpAndSettle();
  await t.tap(find.text('Continuar o terço'));
  await t.pumpAndSettle();
}

Color background(WidgetTester t) =>
    t.widget<Scaffold>(find.byType(Scaffold).last).backgroundColor ??
    Theme.of(t.element(find.byType(Scaffold).last)).scaffoldBackgroundColor;

void main() {
  testWidgets('modo igreja: fundo preto, texto cinza, brilho baixo; '
      'desligar restaura', (t) async {
    final b = FakeBrightness();
    await pumpApp(t, brightness: b, prefs: {'terco.sessao': _session});
    await openPrayer(t);
    expect(b.dimmed, isFalse);
    await t.tap(find.text('Modo igreja'));
    await t.pumpAndSettle();
    expect(background(t), const Color(0xFF000000));
    final prayerText = t.widget<Text>(find.textContaining('cheia de graça'));
    expect(prayerText.style?.color, const Color(0xFFB8B8B8));
    expect(b.dimmed, isTrue);
    await t.tap(find.text('Modo igreja'));
    await t.pumpAndSettle();
    expect(b.dimmed, isFalse);
    expect(background(t), isNot(const Color(0xFF000000)));
  });

  testWidgets('modo igreja fica gravado; sair da tela restaura o brilho', (
    t,
  ) async {
    final b = FakeBrightness();
    await pumpApp(
      t,
      brightness: b,
      prefs: {'terco.sessao': _session, 'terco.modoIgreja': true},
    );
    await openPrayer(t);
    expect(background(t), const Color(0xFF000000));
    expect(b.dimmed, isTrue);
    await t.tap(find.byTooltip('Fechar'));
    await t.pumpAndSettle();
    expect(b.dimmed, isFalse);
    expect(
      (await SharedPreferences.getInstance()).getBool('terco.modoIgreja'),
      isTrue,
    );
  });

  testWidgets('modo igreja: brilho continua baixo na tela de concluído '
      'e volta ao sair dela', (t) async {
    final b = FakeBrightness();
    await pumpApp(
      t,
      brightness: b,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"gozosos","options":{},"index":79}',
        'terco.modoIgreja': true,
      },
    );
    await openPrayer(t);
    expect(b.dimmed, isTrue);
    await t.tap(find.byKey(const Key('tap-next')));
    await t.pumpAndSettle();
    expect(find.text('Terço concluído'), findsOneWidget);
    expect(b.dimmed, isTrue);
    await t.tap(find.text('Voltar ao início'));
    await t.pumpAndSettle();
    expect(b.dimmed, isFalse);
  });
}
