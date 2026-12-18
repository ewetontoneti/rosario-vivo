import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Arquivos que ainda têm português dentro do código.
const _allowedFiles = {
  'lib/features/liturgy/labels_pt.dart',
  'lib/features/liturgy/refs_pt_pt.dart',
  'lib/features/liturgy/labels_pt_pt.dart',
  'lib/features/liturgy/labels_es.dart',
  'lib/features/liturgy/refs_es.dart',
  'lib/features/liturgy/labels_en.dart',
  'lib/features/liturgy/refs_en.dart',
  'lib/features/liturgy/labels_fr.dart',
  'lib/features/liturgy/refs_fr.dart',
  'lib/features/liturgy/labels_it.dart',
  'lib/features/liturgy/refs_it.dart',
  'lib/features/liturgy/labels_pl.dart',
  'lib/features/liturgy/refs_pl.dart',
  'lib/features/liturgy/labels_de.dart',
  'lib/features/liturgy/refs_de.dart',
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

  test(
    'app_es.arb, app_en.arb, app_fr.arb, app_it.arb, app_pl.arb e app_de.arb têm exatamente as chaves de app_pt.arb',
    () {
      Set<String> keys(String name) =>
          (jsonDecode(File('lib/l10n/$name').readAsStringSync())
                  as Map<String, dynamic>)
              .keys
              .toSet();
      final pt = keys('app_pt.arb');
      for (final other in ['es', 'en', 'fr', 'it', 'pl', 'de']) {
        final k = keys('app_$other.arb');
        expect(pt.difference(k), isEmpty, reason: 'faltam em $other');
        expect(k.difference(pt), isEmpty, reason: 'sobram em $other');
      }
    },
  );
}
