import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Palavras do Brasil que não podem aparecer para quem usa o app em português
/// de Portugal. "tela" só vale como palavra inteira (não pega "estrela").
final _brazilian = RegExp(
  r'(?<![\p{L}])(?:você|vocês|celular|celulares|telas?|cadastr\p{L}*|ônibus|registros?|registram|chamad[oa] de)(?![\p{L}])',
  caseSensitive: false,
  unicode: true,
);

Map<String, dynamic> _arb(String name) =>
    jsonDecode(File('lib/l10n/$name').readAsStringSync())
        as Map<String, dynamic>;

/// Todos os textos de um JSON (valores e chaves de texto), em qualquer nível.
Iterable<String> _strings(dynamic v) sync* {
  if (v is String) {
    yield v;
  } else if (v is List) {
    for (final e in v) {
      yield* _strings(e);
    }
  } else if (v is Map) {
    for (final e in v.values) {
      yield* _strings(e);
    }
  }
}

void main() {
  test('o detector acha as palavras do Brasil e não acusa "estrela"', () {
    for (final w in ['Você', 'seu celular', 'a tela', 'cadastro', 'ônibus']) {
      expect(_brazilian.hasMatch(w), isTrue, reason: w);
    }
    for (final w in ['estrela', 'tutela', 'ecrã', 'telemóvel', 'registo']) {
      expect(_brazilian.hasMatch(w), isFalse, reason: w);
    }
  });

  test('ptpt_no_brazilian_words: chaves já resolvidas (pt_PT, senão pt)', () {
    final pt = _arb('app_pt.arb');
    final ptPT = _arb('app_pt_PT.arb');
    final bad = <String>[];
    for (final key in pt.keys) {
      if (key.startsWith('@')) continue;
      final value = (ptPT[key] ?? pt[key]) as String;
      if (_brazilian.hasMatch(value)) bad.add('$key: $value');
    }
    expect(bad, isEmpty, reason: bad.join('\n'));
  });

  test('ptpt_no_brazilian_words: os JSON de assets/conteudo/pt_PT', () {
    final dir = Directory('assets/conteudo/pt_PT');
    final files = dir.listSync().whereType<File>().where(
      (f) => f.path.endsWith('.json'),
    );
    expect(files.length, greaterThanOrEqualTo(5));
    final bad = <String>[];
    for (final f in files) {
      for (final s in _strings(jsonDecode(f.readAsStringSync()))) {
        final m = _brazilian.firstMatch(s);
        if (m != null) bad.add('${f.path}: ${m.group(0)} em "$s"');
      }
    }
    expect(bad, isEmpty, reason: bad.join('\n'));
  });
}
