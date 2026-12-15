import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  const nomes = ['suave_1.mp3', 'suave_2.mp3', 'suave_3.mp3'];

  test('as três músicas existem e têm tamanho razoável', () {
    for (final nome in nomes) {
      final arquivo = File('assets/musica/$nome');
      expect(arquivo.existsSync(), isTrue, reason: nome);
      final bytes = arquivo.lengthSync();
      expect(bytes, greaterThanOrEqualTo(200 * 1024), reason: nome);
      expect(bytes, lessThanOrEqualTo(3 * 1024 * 1024), reason: nome);
    }
  });

  test('CREDITOS.md cita as três e só licenças livres', () {
    final texto = File('assets/musica/CREDITOS.md').readAsStringSync();
    for (final nome in nomes) {
      expect(texto, contains(nome));
    }
    final licencas = RegExp(
      r'^\s*[-*]?\s*\**Licença\**:?\**\s*(.+)$',
      multiLine: true,
    ).allMatches(texto).map((m) => m.group(1)!.trim()).toList();
    expect(licencas.length, nomes.length);
    for (final l in licencas) {
      expect(
        l.startsWith('CC0') || l.startsWith('Domínio público'),
        isTrue,
        reason: l,
      );
      expect(l.toLowerCase(), isNot(contains('cc-by')));
    }
  });

  test('pubspec declara a pasta de músicas', () {
    expect(
      File('pubspec.yaml').readAsStringSync(),
      contains('- assets/musica/'),
    );
  });
}
