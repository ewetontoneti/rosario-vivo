import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/calendar.dart';
import 'package:rosario_vivo/features/liturgy/labels_en.dart';
import 'package:rosario_vivo/features/liturgy/labels_es.dart';
import 'package:rosario_vivo/features/liturgy/labels_pt_pt.dart';
import 'package:rosario_vivo/features/liturgy/rules_loader.dart';

Map<String, String> _names(String path) =>
    (jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>)
        .cast<String, String>();

/// Os países de língua francesa escolhidos no seletor do calendário em outro
/// idioma não mostram nomes em francês: pt, ptPT, es e en têm nome próprio
/// para cada festa dos 18 países.
void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final frSaints = _names('assets/conteudo/fr/santoral_names.json');
  final caFr = _names('assets/conteudo/calendarios/CA.fr.names.json');
  final ptNames = _names('assets/conteudo/calendarios/nomes_pt.json');
  final ptPtOverlay = {
    ...ptNames,
    ..._names('assets/conteudo/calendarios/nomes_pt_pt.json'),
  };
  final ptPtSaints = _names('assets/conteudo/pt_PT/santoral_names.json');
  final esSaints = _names('assets/conteudo/es/santoral_nombres.json');
  final enSaints = _names('assets/conteudo/en/santoral_names.json');

  LiturgyLabels labelsFor(String lang, String code) => switch (lang) {
    'pt' => PtLabels(ptNames, code),
    'ptPT' => PtPtLabels(ptPtSaints, ptPtOverlay, code),
    'es' => EsLabels(esSaints),
    'en' => EnLabels(enSaints),
    _ => throw ArgumentError(lang),
  };

  // Nome em francês de cada festa própria (o do JSON; o Canadá usa o arquivo
  // de nomes porque o CA.json está em inglês).
  String frenchName(String code, Map e) => code == 'CA'
      ? caFr[e['id']]!
      : (frSaints[e['id']] ?? e['nombre'] as String);

  for (final lang in ['pt', 'ptPT', 'es', 'en']) {
    test('$lang: festas próprias dos 18 países de língua francesa têm nome '
        'próprio, 2026–2028', () {
      var checked = 0;
      for (final code in kFrenchCountries) {
        final json =
            jsonDecode(
                  File(
                    'assets/conteudo/calendarios/$code.json',
                  ).readAsStringSync(),
                )
                as Map<String, dynamic>;
        final rules = rulesFromJson(jsonEncode(json));
        final labels = labelsFor(lang, code);
        final proper = {
          for (final e in json['propio'] as List)
            e['id'] as String: e as Map<String, dynamic>,
        };
        // Cada festa própria: nome não vazio e fora do francês.
        for (final e in proper.values) {
          final n = labels.saint(e['id'] as String, e['nombre'] as String);
          final fr = frenchName(code, e);
          expect(n.trim(), isNotEmpty, reason: '$lang $code.${e['id']}');
          if (code != 'CA' || lang != 'en') {
            expect(n, isNot(fr), reason: '$lang $code.${e['id']} em francês');
          }
          checked++;
        }
        // Dia a dia: nenhum nome vazio nem igual ao nome francês da festa.
        final frNames = {
          for (final e in proper.values)
            if (code != 'CA' || lang != 'en') frenchName(code, e),
        };
        for (
          var d = DateTime.utc(2026);
          d.year < 2029;
          d = d.add(const Duration(days: 1))
        ) {
          final day = dayOf(d, santoral, rules: rules, labels: labels);
          for (final c in [day.main, ...day.optional]) {
            expect(c.name.trim(), isNotEmpty, reason: '$lang $code $d');
            expect(frNames, isNot(contains(c.name)), reason: '$lang $code $d');
          }
        }
      }
      expect(checked, greaterThan(100));
    });
  }

  test('nomes_pt_pt só tem chaves PAIS.id que existem em nomes_pt', () {
    for (final k in _names(
      'assets/conteudo/calendarios/nomes_pt_pt.json',
    ).keys) {
      expect(ptNames.containsKey(k), isTrue, reason: k);
    }
    expect(ptPtOverlay['LU.anno_of_cologne_bishop'], contains('Colónia'));
    expect(ptNames['LU.anno_of_cologne_bishop'], contains('Colônia'));
  });

  test('exemplos conferidos: Joana d’Arc nos quatro idiomas', () {
    final e = {'id': 'joan_of_arc_virgin', 'nombre': 'Sainte Jeanne d’Arc'};
    expect(
      labelsFor('pt', 'FR').saint(e['id']!, e['nombre']!),
      'Santa Joana d’Arc, virgem',
    );
    expect(
      labelsFor('es', 'FR').saint(e['id']!, e['nombre']!),
      'Santa Juana de Arco, virgen',
    );
    expect(
      labelsFor('en', 'FR').saint(e['id']!, e['nombre']!),
      'Saint Joan of Arc, Virgin',
    );
  });
}
