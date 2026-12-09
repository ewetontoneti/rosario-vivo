import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/rosary/rosary_content.dart';

import '../../helpers/app_harness.dart';

void main() {
  late RosaryContent c;
  setUp(() async {
    final container = ProviderContainer(overrides: await testOverrides());
    addTearDown(container.dispose);
    c = await container.read(rosaryContentProvider.future);
  });

  test('tem as 12 orações do terço e 5 mistérios por conjunto', () {
    for (final id in [
      'sinal',
      'oferecimento',
      'creio',
      'pai_nosso',
      'ave_maria',
      'gloria',
      'o_meu_jesus',
      'agradecimento',
      'salve_rainha',
      'eterno_pai',
      'pela_sua_dolorosa',
      'deus_santo',
    ]) {
      expect(c.prayer(id).text, isNotEmpty, reason: id);
    }
    for (final s in MysterySet.values) {
      final ms = c.mysteries(s);
      expect(ms, hasLength(5));
      expect(ms.map((m) => m.number), [1, 2, 3, 4, 5]);
      expect(ms.every((m) => m.set == s), isTrue);
    }
    expect(c.setTitle(MysterySet.dolorosos), 'Mistérios Dolorosos');
    expect(
      c.mysteries(MysterySet.dolorosos).first.title,
      'A agonia de Jesus no Horto das Oliveiras',
    );
  });

  test('nenhuma referência usa dois-pontos (formato católico com vírgula)', () {
    for (final s in MysterySet.values) {
      for (final m in c.mysteries(s)) {
        expect(m.reference, isNot(contains(':')));
        expect(m.reference, matches(RegExp(r'^\w+ \d+,\d')));
      }
    }
  });

  test('Ave-Maria é exatamente a do texto fixado', () {
    expect(
      c.prayer('ave_maria').text,
      startsWith('Ave Maria, cheia de graça, o Senhor é convosco;'),
    );
    expect(c.prayer('ave_maria').title, 'Ave-Maria');
  });

  test('oração desconhecida dá erro claro', () {
    expect(() => c.prayer('nao_existe'), throwsArgumentError);
  });
}
