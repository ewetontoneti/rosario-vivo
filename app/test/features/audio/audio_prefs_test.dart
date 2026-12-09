import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/prefs.dart';
import 'package:rosario_vivo/features/audio/audio_prefs.dart';

import '../../helpers/app_harness.dart';

void main() {
  test('prefs_default_and_persist', () async {
    final c1 = ProviderContainer(overrides: await testOverrides());
    addTearDown(c1.dispose);
    final p = c1.read(audioPrefsProvider);
    expect(p.enabled, isTrue);
    expect(p.voice, RosaryVoice.leo);
    expect(p.speed, 1.0);
    c1.read(audioPrefsProvider.notifier)
      ..setVoice(RosaryVoice.elena)
      ..setSpeed(0.9)
      ..setEnabled(false);
    // Novo container com o mesmo armazenamento (não reinicia os valores).
    final sp = c1.read(sharedPreferencesProvider);
    final c2 = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(sp)],
    );
    addTearDown(c2.dispose);
    final q = c2.read(audioPrefsProvider);
    expect(q.voice, RosaryVoice.elena);
    expect(q.speed, 0.9);
    expect(q.enabled, isFalse);
  });

  test('velocidade gravada inválida volta para 1.0', () async {
    final c = ProviderContainer(
      overrides: await testOverrides(
        prefs: {'audio.velocidade': 7.0, 'audio.voz': 'xyz'},
      ),
    );
    addTearDown(c.dispose);
    expect(c.read(audioPrefsProvider).speed, 1.0);
    expect(c.read(audioPrefsProvider).voice, RosaryVoice.leo);
  });
}
