import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/current_day.dart';
import 'package:rosario_vivo/features/rosary/rosary_content.dart';
import 'package:rosario_vivo/features/rosary/rosary_script.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fixed_clock.dart';

const _off = RosaryOptions(
  oferecimento: false,
  abertura: false,
  oMeuJesus: false,
  agradecimento: false,
  salveRainha: false,
);

List<String> ids(List<RosaryStep> s) => s.map((x) => x.prayerId).toList();

void main() {
  test('terço com tudo ligado tem 80 passos', () {
    expect(
      buildRosary(
        RosaryKind.terco,
        MysterySet.gozosos,
        const RosaryOptions(),
      ).length,
      80,
    );
  });

  test('terço com tudo desligado tem 66 passos', () {
    // sinal 1 + por mistério (anúncio, PN, 10 AM, Glória) 13x5 = 65
    expect(buildRosary(RosaryKind.terco, MysterySet.gozosos, _off).length, 66);
  });

  test('ordem do terço: sinal, oferecimento, creio, PN, 3 AM, glória, '
      'depois 1º mistério', () {
    final s = buildRosary(
      RosaryKind.terco,
      MysterySet.dolorosos,
      const RosaryOptions(),
    );
    expect(ids(s).take(10).toList(), [
      'sinal',
      'oferecimento',
      'creio',
      'pai_nosso',
      'ave_maria',
      'ave_maria',
      'ave_maria',
      'gloria',
      'misterio',
      'pai_nosso',
    ]);
    expect(s.sublist(4, 7).map((x) => x.intro), [1, 2, 3]);
    expect(s[8].announce, isTrue);
    expect(s[8].set, MysterySet.dolorosos);
    expect(s[8].mystery, 1);
  });

  test('cada dezena tem contas 1..10 e termina com glória e ó meu Jesus', () {
    final s = buildRosary(
      RosaryKind.terco,
      MysterySet.gozosos,
      const RosaryOptions(),
    );
    for (var m = 1; m <= 5; m++) {
      final dec = s.where((x) => x.mystery == m).toList();
      expect(ids(dec), [
        'misterio',
        'pai_nosso',
        for (var i = 0; i < 10; i++) 'ave_maria',
        'gloria',
        'o_meu_jesus',
      ]);
      expect(dec.where((x) => x.prayerId == 'ave_maria').map((x) => x.bead), [
        1,
        2,
        3,
        4,
        5,
        6,
        7,
        8,
        9,
        10,
      ]);
    }
  });

  test('termina com agradecimento e salve-rainha', () {
    final s = buildRosary(
      RosaryKind.terco,
      MysterySet.gozosos,
      const RosaryOptions(),
    );
    expect(ids(s).sublist(78), ['agradecimento', 'salve_rainha']);
    expect(s.last.mystery, isNull);
  });

  test('rosário completo: 4 conjuntos na ordem, sem repetir, 290 passos', () {
    final s = buildRosary(
      RosaryKind.rosarioCompleto,
      MysterySet.dolorosos,
      const RosaryOptions(),
    );
    expect(s.length, 290);
    final announced = s
        .where((x) => x.announce)
        .map((x) => (x.set, x.mystery))
        .toList();
    expect(announced, [
      for (final set in MysterySet.values)
        for (var m = 1; m <= 5; m++) (set, m),
    ]);
    expect(ids(s).where((i) => i == 'creio'), hasLength(1));
    expect(ids(s).where((i) => i == 'salve_rainha'), hasLength(1));
  });

  test('terço da misericórdia: 62 passos, ignora as opções', () {
    final s = buildRosary(RosaryKind.misericordia, MysterySet.gozosos, _off);
    expect(s.length, 62);
    expect(ids(s).take(4).toList(), [
      'sinal',
      'pai_nosso',
      'ave_maria',
      'creio',
    ]);
    for (var d = 0; d < 5; d++) {
      final dec = ids(s).sublist(4 + d * 11, 4 + d * 11 + 11);
      expect(dec, [
        'eterno_pai',
        for (var i = 0; i < 10; i++) 'pela_sua_dolorosa',
      ]);
    }
    expect(ids(s).sublist(59), ['deus_santo', 'deus_santo', 'deus_santo']);
    expect(s.every((x) => !x.announce), isTrue);
  });

  test('mistério do dia', () {
    expect(mysteryOfDay(DateTime(2026, 12, 7)), MysterySet.gozosos);
    expect(mysteryOfDay(DateTime(2026, 12, 8)), MysterySet.dolorosos);
    expect(mysteryOfDay(DateTime(2026, 12, 9)), MysterySet.gloriosos);
    expect(mysteryOfDay(DateTime(2026, 12, 10)), MysterySet.luminosos);
    expect(mysteryOfDay(DateTime(2026, 12, 11)), MysterySet.dolorosos);
    expect(mysteryOfDay(DateTime(2026, 12, 12)), MysterySet.gozosos);
    expect(mysteryOfDay(DateTime(2026, 12, 13)), MysterySet.gloriosos);
  });

  test('mystery_follows_current_day: virar o dia muda o mistério', () async {
    final clock = FixedClock(DateTime(2026, 12, 9, 23, 59));
    final c = ProviderContainer(overrides: await testOverrides(clock: clock));
    addTearDown(c.dispose);
    expect(c.read(mysteryOfDayProvider), MysterySet.gloriosos);
    clock.value = DateTime(2026, 12, 10, 0, 0, 1);
    c.read(currentDayProvider.notifier).refresh();
    expect(c.read(mysteryOfDayProvider), MysterySet.luminosos);
  });

  test('opções vão e voltam em JSON', () {
    const o = RosaryOptions(oMeuJesus: false, salveRainha: false);
    final back = RosaryOptions.fromJson(o.toJson());
    expect(back.oMeuJesus, isFalse);
    expect(back.salveRainha, isFalse);
    expect(back.oferecimento, isTrue);
    expect(back, o);
  });
}
