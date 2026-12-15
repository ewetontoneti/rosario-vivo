import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/features/rosary/rosary_content.dart';

void main() {
  test('20 pinturas em domínio público, com créditos e peso leve', () {
    final file = File('assets/arte/creditos.json');
    expect(file.existsSync(), isTrue, reason: 'creditos.json deve existir');
    final creditos =
        jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;

    final esperadas = <String>{
      for (final s in MysterySet.values)
        for (var n = 1; n <= 5; n++) '${s.name}_$n',
    };
    expect(creditos.keys.toSet(), esperadas);

    for (final chave in esperadas) {
      final c = creditos[chave] as Map<String, dynamic>;
      for (final campo in [
        'titulo',
        'autor',
        'ano',
        'acervo',
        'fonte',
        'licenca',
      ]) {
        expect(
          (c[campo] as String?)?.trim().isNotEmpty ?? false,
          isTrue,
          reason: '$chave sem $campo',
        );
      }
      expect(
        (c['fonte'] as String).startsWith(
          'https://commons.wikimedia.org/wiki/File:',
        ),
        isTrue,
        reason: '$chave: fonte deve ser a página do arquivo no Commons',
      );
      expect(c['licenca'], 'Domínio público', reason: '$chave: licença');
      expect(
        (c['acervo'] as String).startsWith('Obra de'),
        isFalse,
        reason: '$chave: acervo genérico, informe o museu',
      );
      final jpg = File('assets/arte/$chave.jpg');
      expect(jpg.existsSync(), isTrue, reason: '$chave.jpg ausente');
      expect(
        jpg.lengthSync(),
        lessThanOrEqualTo(250 * 1024),
        reason: '$chave.jpg passa de 250 KB',
      );
    }
  });
}
