import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/idiomas/idiomas_novos.dart';
import 'package:rosario_vivo/features/prayers/prayers_content.dart';

/// Busca sem acentos nos 16 idiomas, com as letras dos 8 idiomas novos
/// (`searchLetters`) somadas numa tabela só (junção da 1.8.0).
void main() {
  test('as letras dos 8 idiomas novos não brigam entre si na soma', () {
    for (final e in kIdiomasNovos.entries) {
      for (final l in e.value.searchLetters.entries) {
        expect(
          normalize(l.key),
          l.value,
          reason: '${e.key}: "${l.key}" deveria virar "${l.value}"',
        );
      }
    }
  });

  // pasta do conteúdo ('' = português do Brasil) → busca sem acentos e a
  // oração que ela tem de achar.
  const casos = {
    '': ('ato de fe', 'ato_de_fe'),
    'pt_PT': ('ave-maria', 'ave_maria'),
    'es': ('senal de la cruz', 'sinal'),
    'en': ('hail mary', 'ave_maria'),
    'fr': ('symbole des apotres', 'creio'),
    'it': ('atto di carita', 'ato_de_caridade'),
    'pl': ('zdrowas maryjo', 'ave_maria'),
    'de': ('gegrusset seist du', 'ave_maria'),
    'id': ('salam maria', 'ave_maria'),
    'vi': ('kinh kinh mung', 'ave_maria'),
    'ko': ('성모송', 'ave_maria'),
    'hu': ('udvozlegy, maria', 'ave_maria'),
    'nl': ('judas thaddeus', 'sao_judas_tadeu'),
    'hr': ('cin vjere', 'ato_de_fe'),
    'sk': ('otce nas', 'pai_nosso'),
    'lt': ('teve musu', 'pai_nosso'),
  };

  for (final c in casos.entries) {
    test(
      'busca sem acentos acha a oração em "${c.key.isEmpty ? 'pt' : c.key}"',
      () {
        final pasta = c.key.isEmpty ? '' : '${c.key}/';
        final j =
            jsonDecode(
                  File(
                    'assets/conteudo/${pasta}oracoes.json',
                  ).readAsStringSync(),
                )
                as Map<String, dynamic>;
        final (busca, id) = c.value;
        final achou = [
          for (final p in j['oracoes'] as List)
            if (normalize(
              '${(p as Map)['titulo']} ${p['texto']}',
            ).contains(normalize(busca)))
              p['id'],
        ];
        expect(achou, contains(id));
      },
    );
  }
}
