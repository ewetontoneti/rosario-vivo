import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/audio_port.dart';

import '../helpers/app_harness.dart';

void main() {
  test('NoAudioPort: indisponível e não toca nada', () async {
    const p = NoAudioPort();
    expect(p.available, isFalse);
    expect(await p.playClip('x', speed: 1), isFalse);
  });

  testWidgets('audio_init_failure_falls_back_to_text', (t) async {
    await pumpApp(
      t,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"gozosos","options":{},"index":4}',
      },
      extra: [audioPortProvider.overrideWithValue(const NoAudioPort())],
    );
    await t.tap(find.text('Continuar o terço'));
    await t.pumpAndSettle();
    expect(find.byKey(const Key('audio-toggle')), findsNothing);
    expect(find.text('Orações iniciais · 1ª Ave-Maria'), findsOneWidget);
    await t.tap(find.byKey(const Key('tap-next')));
    await t.pumpAndSettle();
    expect(find.text('Orações iniciais · 2ª Ave-Maria'), findsOneWidget);
  });
}
