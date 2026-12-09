import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/rosary/rosary_script.dart';
import 'package:rosario_vivo/features/rosary/rosary_session.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/app_harness.dart';

const _off = RosaryOptions(
  oferecimento: false,
  abertura: false,
  oMeuJesus: false,
  agradecimento: false,
  salveRainha: false,
);

Future<ProviderContainer> make([Map<String, Object> prefs = const {}]) async {
  final c = ProviderContainer(overrides: await testOverrides(prefs: prefs));
  addTearDown(c.dispose);
  return c;
}

/// Novo container sobre as mesmas preferências gravadas (app reaberto).
Future<ProviderContainer> reopen() async {
  final sp = await SharedPreferences.getInstance();
  final saved = {for (final k in sp.getKeys()) k: sp.get(k)!};
  return make(saved);
}

void main() {
  test(
    'resume_after_restart: index gravado volta num container novo',
    () async {
      final c = await make();
      final n = c.read(rosarySessionProvider.notifier)
        ..start(RosaryKind.terco, MysterySet.dolorosos);
      for (var i = 0; i < 17; i++) {
        n.next();
      }
      final c2 = await reopen();
      final s = c2.read(rosarySessionProvider)!;
      expect(s.index, 17);
      expect(s.set, MysterySet.dolorosos);
      expect(s.kind, RosaryKind.terco);
    },
  );

  test(
    'options_change_keeps_session: mudar opções no meio não muda a sessão',
    () async {
      final c = await make();
      final n = c.read(rosarySessionProvider.notifier)
        ..start(RosaryKind.terco, MysterySet.gozosos);
      for (var i = 0; i < 79; i++) {
        n.next();
      }
      c.read(rosaryOptionsProvider.notifier).set(_off);
      expect(c.read(rosarySessionProvider)!.steps.length, 80);
      expect(c.read(rosarySessionProvider)!.finished, isFalse);
      n.next();
      expect(c.read(rosarySessionProvider)!.finished, isTrue);
      final c2 = await reopen();
      expect(c2.read(rosarySessionProvider)!.steps.length, 80);
    },
  );

  test(
    'previous no primeiro passo fica no 0; next depois do fim não passa',
    () async {
      final c = await make();
      final n = c.read(rosarySessionProvider.notifier)
        ..start(RosaryKind.misericordia, MysterySet.gozosos);
      n.previous();
      expect(c.read(rosarySessionProvider)!.index, 0);
      for (var i = 0; i < 70; i++) {
        n.next();
      }
      expect(c.read(rosarySessionProvider)!.index, 62);
      n.restart();
      expect(c.read(rosarySessionProvider)!.index, 0);
      n.clear();
      expect(c.read(rosarySessionProvider), isNull);
      expect((await reopen()).read(rosarySessionProvider), isNull);
    },
  );

  test('start usa as opções atuais', () async {
    final c = await make();
    c.read(rosaryOptionsProvider.notifier).set(_off);
    c
        .read(rosarySessionProvider.notifier)
        .start(RosaryKind.terco, MysterySet.gozosos);
    expect(c.read(rosarySessionProvider)!.steps.length, 66);
    expect((await reopen()).read(rosaryOptionsProvider), _off);
  });

  test('JSON corrompido em terco.sessao é ignorado, sem erro', () async {
    final c = await make({'terco.sessao': '{isso não é json'});
    expect(c.read(rosarySessionProvider), isNull);
    final c2 = await make({'terco.sessao': '{"kind":"xyz","index":3}'});
    expect(c2.read(rosarySessionProvider), isNull);
  });
}
