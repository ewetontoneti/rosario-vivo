import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Nas referências "Sl G(H)", G é a numeração grega (Vulgata) e H a hebraica.
/// Fora dos trechos com letra (9A, 113B, 147B...), H é sempre G ou G + 1.
/// Pegou "Sl 124(123)" trocado em 10 festas próprias (GB, CA, NZ, UG, PH, MX, PL).
void main() {
  test('salmos das leituras próprias: número hebraico = grego ou grego + 1', () {
    final files = Directory('assets/conteudo')
        .listSync()
        .whereType<File>()
        .where((f) => f.uri.pathSegments.last.startsWith('leituras_propias'))
        .toList();
    expect(files, isNotEmpty);
    final re = RegExp(r'Sl (\d+)\((\d+)\)');
    final wrong = <String>[];
    var checked = 0;
    for (final f in files) {
      for (final m in re.allMatches(f.readAsStringSync())) {
        final g = int.parse(m.group(1)!);
        final h = int.parse(m.group(2)!);
        checked++;
        if (h != g && h != g + 1) {
          wrong.add('${f.uri.pathSegments.last}: ${m.group(0)}');
        }
      }
    }
    expect(checked, greaterThan(50));
    expect(wrong, isEmpty);
  });
}
