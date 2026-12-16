import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/labels_es.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';
import 'package:rosario_vivo/features/liturgy/refs_es.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final names =
      (jsonDecode(
                File(
                  'assets/conteudo/es/santoral_nombres.json',
                ).readAsStringSync(),
              )
              as Map<String, dynamic>)
          .cast<String, String>();
  final table = parseReadings(
    File('assets/conteudo/leituras.json').readAsStringSync(),
  );

  test('refEs_converts_books_and_separator', () {
    expect(refEs('Jo 3,16-18'), 'Jn 3, 16-18');
    expect(refEs('At 2,1-11'), 'Hch 2, 1-11');
    expect(refEs('Jn 3,1-10'), 'Jon 3, 1-10');
    expect(refEs('Hab 1,12-2,4'), 'Hab 1, 12-2, 4');
    expect(refEs('Tb 1,3; 2,1a-8'), 'Tob 1, 3; 2, 1a-8');
  });

  test('refEs_psalms_use_lectionary_numbering', () {
    expect(
      refEs('Sl 90(91),1-2.3-4.5-6.10-11 (R. 11)'),
      'Sal 90, 1-2.3-4.5-6.10-11 (R. 11)',
    );
    expect(refEs('Sl 18(19A),2-3.4-5 (R. 5a)'), 'Sal 18, 2-3.4-5 (R. 5a)');
    expect(
      refEs('Sl 24(25),4-5ab.8-9.10 e 14 (R. Lc 21,28)'),
      'Sal 24, 4-5ab.8-9.10 y 14 (R. Lc 21,28)',
    );
    expect(
      refEs('Sl 144(145),10-11,12-13ab,17-18 (R. 12a)'),
      'Sal 144, 10-11,12-13ab,17-18 (R. 12a)',
    );
  });

  test('every_reference_in_leituras_converts_to_known_book', () {
    final bad = <String>[];
    for (final e in table.entries) {
      for (final r in e.value) {
        for (final ref in [r.ref, ?r.shortRef]) {
          final es = refEs(ref);
          final head = es.replaceFirst(RegExp(r'^o\s+'), '');
          if (RegExp(r'\d[(\[]\d').hasMatch(es)) bad.add('$ref -> $es');
          final book = RegExp(r'^(\d?[A-Za-zÀ-ÿ]+)').firstMatch(head)?.group(1);
          if (!spanishBookAbbreviations.contains(book)) {
            bad.add('${e.key}: $ref -> $es');
          }
        }
      }
    }
    expect(bad, isEmpty);
  });

  test('es_labels_basic_names', () {
    const l = EsLabels();
    final t = dayOf(d(2026, 12, 25), santoral, labels: l);
    expect(
      l.temporal('christmas', t.time, d(2026, 12, 25)),
      'Natividad del Señor',
    );
  });

  test('santoral_nombres_cover_all_ids', () {
    for (final e in santoral.entries) {
      expect(names[e.id], isNotNull, reason: e.id);
      expect(names[e.id]!.trim(), isNotEmpty);
    }
    expect(names['mary_mother_of_the_church'], isNotNull);
    expect(names['immaculate_heart_of_mary'], isNotNull);
  });

  test('es_labels_name_every_day_2024_2032', () {
    final es = EsLabels(names);
    const pt = PtLabels();
    var checked = 0;
    final sameName = <String>{};
    for (
      var x = d(2024, 1, 1);
      x.year <= 2032;
      x = d(x.year, x.month, x.day + 1)
    ) {
      for (final rules in [romanRules, brazilRules]) {
        final a = dayOf(x, santoral, rules: rules, labels: es);
        final b = dayOf(x, santoral, rules: rules, labels: pt);
        expect(a.main.name.trim(), isNotEmpty, reason: '$x');
        if (a.main.name == b.main.name) sameName.add(a.main.name);
        checked++;
      }
    }
    expect(checked, greaterThan(5000));
    // Só nomes que são iguais nas duas línguas (nomes próprios).
    expect(sameName, <String>{'Sábado Santo', 'Santos Inocentes, mártires'});
  });

  test('roman_calendar_every_day_has_readings', () {
    final missing = <String>[];
    for (
      var x = d(2026, 1, 1);
      x.year <= 2030;
      x = d(x.year, x.month, x.day + 1)
    ) {
      final day = dayOf(
        x,
        santoral,
        rules: romanRules,
        labels: EsLabels(names),
      );
      if (readingsFor(day, table) == null) missing.add('$x ${day.readingsKey}');
    }
    // Lacuna conhecida: o 7º Domingo da Páscoa só existe em leituras.json como
    // Ascensão (domingo, no Brasil); sem a Ascensão na quinta, falta a chave
    // easter.week7.1.<ciclo>. Nada foi inventado; ver o relatório da Tarefa 3.
    expect(missing.where((m) => !m.contains('easter.week7.1.')), isEmpty);
    expect(missing, hasLength(5));
  });

  test('readings_url_per_language', () {
    expect(
      readingsUrlFor(AppLanguage.pt),
      'https://www.cnbb.org.br/liturgia-diaria/',
    );
    expect(
      readingsUrlFor(AppLanguage.es),
      'https://www.vaticannews.va/es/evangelio-de-hoy.html',
    );
  });
}
