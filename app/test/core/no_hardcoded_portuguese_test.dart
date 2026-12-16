import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Arquivos que ainda têm português dentro do código.
const _allowedFiles = {
  // removido na Tarefa 2 (os nomes das celebrações vão para labels_pt.dart)
  'lib/features/liturgy/calendar.dart',
  'lib/features/liturgy/labels_pt.dart',
};

/// Uma linha com este marcador não é texto da tela (por exemplo, uma tabela
/// de letras usada para tirar acentos).
const _marker = 'l10n-ignore';

final _accented = RegExp('[áàâãéêíóôõúçÁÀÂÃÉÊÍÓÔÕÚÇ]');
final _literal = RegExp(
  r'"(?:\\.|[^"\\\n])*"' // aspas duplas
  "|'(?:\\\\.|[^'\\\\\\n])*'", // aspas simples
);
final _exempt = RegExp(r'debugPrint|FormatException|ArgumentError');

void main() {
  test('nenhum texto em português preso no código', () {
    final found = <String>[];
    for (final f in Directory('lib').listSync(recursive: true)) {
      if (f is! File || !f.path.endsWith('.dart')) continue;
      final path = f.path.replaceAll('\\', '/');
      if (path.startsWith('lib/l10n/') || _allowedFiles.contains(path)) {
        continue;
      }
      final lines = f.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i];
        if (line.trimLeft().startsWith('//')) continue;
        if (line.contains(_marker) || line.contains(_exempt)) continue;
        for (final m in _literal.allMatches(line)) {
          if (_accented.hasMatch(m.group(0)!)) {
            found.add('$path:${i + 1}: ${line.trim()}');
          }
        }
      }
    }
    expect(
      found,
      isEmpty,
      reason: 'Mova estes textos para o ARB:\n${found.join('\n')}',
    );
  });

  test('app_es.arb tem exatamente as mesmas chaves de app_pt.arb', () {
    Set<String> keys(String name) =>
        (jsonDecode(File('lib/l10n/$name').readAsStringSync())
                as Map<String, dynamic>)
            .keys
            .toSet();
    final pt = keys('app_pt.arb');
    final es = keys('app_es.arb');
    expect(pt.difference(es), isEmpty, reason: 'faltam no espanhol');
    expect(es.difference(pt), isEmpty, reason: 'sobram no espanhol');
  });
}
