import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';

Map<String, dynamic> read(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

String two(int n) => n.toString().padLeft(2, '0');

String _fold(String s) {
  const from = 'áàâãéèêíóôõúüçñ';
  const to = 'aaaaeeeiooouucn';
  final b = StringBuffer();
  for (final ch in s.toLowerCase().split('')) {
    final i = from.indexOf(ch);
    b.write(i < 0 ? ch : to[i]);
  }
  return b.toString();
}

/// Palavras que identificam o santo no nome (sem títulos e artigos).
Set<String> _words(String s) {
  const stop = {
    'saint',
    'saints',
    'blessed',
    'the',
    'and',
    'of',
    'bishop',
    'bishops',
    'priest',
    'priests',
    'martyr',
    'martyrs',
    'virgin',
    'religious',
    'abbot',
    'abbess',
    'pope',
    'doctor',
    'church',
    'deacon',
    'monk',
    'king',
    'our',
    'lady',
    'companions',
    'apostle',
    'secondary',
    'patron',
    'nigeria',
  };
  return {
    for (final w in _fold(s).split(RegExp(r'[^a-z]+')))
      if (w.length > 2 && !stop.contains(w)) w,
  };
}

void main() {
  final santos = read('assets/conteudo/en/santos.json');

  test('todo santo próprio dos 16 países de inglês tem texto', () {
    var n = 0;
    final seen = <String>{};
    for (final code in kEnglishCountries) {
      final j = read('assets/conteudo/calendarios/$code.json');
      var entries = [...(j['propio'] as List? ?? const [])];
      if (code == 'US') {
        // Em inglês, os EUA somam as 2 memórias do arquivo extra.
        entries = [
          ...entries,
          ...(jsonDecode(
                File(
                  'assets/conteudo/calendarios/US.en.missing_propio.json',
                ).readAsStringSync(),
              )
              as List),
        ];
        seen.add(code);
      }
      for (final e in entries) {
        n++;
        final id = e['id'] as String;
        final mmdd = '${two(e['mes'] as int)}${two(e['dia'] as int)}';
        final own = santos['$code.$id'];
        if (own != null) {
          expect((own['texto'] as String).length, greaterThan(80));
          continue;
        }
        // Sem texto próprio: o MMDD tem de ser do mesmo santo.
        final nome = santos[mmdd]!['nome'] as String;
        expect(
          _words(e['nombre'] as String).intersection(_words(nome)),
          isNotEmpty,
          reason: '$code.$id ($mmdd): "$nome" não é o mesmo santo',
        );
      }
    }
    expect(n, greaterThan(150));
    expect(seen, {'US'});
  });

  test('US: as 2 memórias do inglês têm texto próprio', () {
    for (final k in [
      'US.damien_de_veuster_priest',
      'US.elizabeth_of_portugal',
    ]) {
      expect(santos[k], isNotNull, reason: k);
      expect((santos[k]['texto'] as String).length, greaterThan(80));
    }
  });
}
