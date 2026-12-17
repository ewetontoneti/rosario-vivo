import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/labels_pt_pt.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';
import 'package:rosario_vivo/features/liturgy/refs_pt_pt.dart';

import '../../helpers/app_harness.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

CalendarRules rulesOf(String code) => rulesFromJson(
  File('assets/conteudo/calendarios/$code.json').readAsStringSync(),
);

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final names =
      (jsonDecode(
                File(
                  'assets/conteudo/pt_PT/santoral_names.json',
                ).readAsStringSync(),
              )
              as Map<String, dynamic>)
          .cast<String, String>();
  final labels = PtPtLabels(names, const {}, 'PT');

  test(
    'nenhum nome vazio de 2024 a 2032 em ptPT (7 países)',
    () {
      for (final code in kPortugueseCountries) {
        final r = rulesOf(code);
        for (
          var x = d(2024, 1, 1);
          x.year <= 2032;
          x = d(x.year, x.month, x.day + 1)
        ) {
          final l = dayOf(x, santoral, rules: r, labels: labels);
          expect(l.main.name.trim(), isNotEmpty, reason: '$code $x');
          for (final o in l.optional) {
            expect(o.name.trim(), isNotEmpty, reason: '$code $x ${o.id}');
          }
        }
      }
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );

  test('todo id do santoral e todo próprio dos 7 países tem nome em pt-PT', () {
    for (final e in santoral.entries) {
      expect(names[e.id]?.trim() ?? '', isNotEmpty, reason: e.id);
    }
    for (final code in kPortugueseCountries) {
      for (final p in rulesOf(code).proper) {
        expect(labels.saint(p.id, p.name).trim(), isNotEmpty, reason: p.id);
      }
    }
  });

  test('nomes de ptPT sem palavras do Brasil', () {
    final bad = RegExp(r'ônibus|celular|\btela\b|cadastr|registro');
    for (final n in [
      ...names.values,
      for (final c in kPortugueseCountries)
        for (final p in rulesOf(c).proper) p.name,
    ]) {
      expect(bad.hasMatch(n), isFalse, reason: n);
    }
  });

  test('12/10 sem Aparecida e 13/5 com Fátima nos 7 países', () {
    for (final code in kPortugueseCountries) {
      final r = rulesOf(code);
      for (final y in [2026, 2027, 2028, 2029]) {
        final o = dayOf(d(y, 10, 12), santoral, rules: r, labels: labels);
        expect(
          [o.main.id, ...o.optional.map((c) => c.id)],
          isNot(contains('our_lady_of_aparecida')),
          reason: '$code $y',
        );
        final f = dayOf(d(y, 5, 13), santoral, rules: r, labels: labels);
        final ids = [f.main.id, ...f.optional.map((c) => c.id)];
        // Domingo ou solenidade (Ascensão, Pentecostes) tomam o lugar dela.
        final taken =
            f.main.rank == Rank.sunday ||
            (f.main.rank == Rank.solemnity &&
                f.main.id != 'our_lady_of_fatima');
        if (!taken) {
          expect(ids, contains('our_lady_of_fatima'), reason: '$code $y');
        }
      }
    }
  });

  test('datas conhecidas de Portugal', () {
    const s = Rank.solemnity, f = Rank.feast, m = Rank.memorial;
    final pt = rulesOf('PT');
    final cases = <(int, int, int, String, Rank)>[
      (2026, 2, 4, 'john_de_britto_priest_and_martyr', m),
      (2027, 2, 4, 'john_de_britto_priest_and_martyr', m),
      (2026, 5, 13, 'our_lady_of_fatima', f),
      (2026, 6, 13, 'anthony_of_padua_priest', f),
      (2026, 7, 4, 'elizabeth_of_portugal', m),
      (2026, 7, 18, 'bartholomew_of_the_martyrs_bishop', m),
      (2026, 11, 6, 'nuno_of_saint_mary_religious', m),
      (2026, 1, 4, 'epiphany', s),
      (2026, 5, 17, 'ascension_of_the_lord', s),
      (2026, 6, 4, 'corpus_christi', s),
    ];
    for (final (y, mo, dd, id, rank) in cases) {
      final l = dayOf(d(y, mo, dd), santoral, rules: pt, labels: labels);
      expect([l.main.id, l.main.rank], [id, rank], reason: '$y-$mo-$dd');
    }
  });

  test('datas conhecidas dos outros países lusófonos', () {
    const s = Rank.solemnity;
    final cases = <(String, int, int, int, String, Rank)>[
      ('AO', 2026, 5, 13, 'our_lady_of_fatima', Rank.feast),
      ('AO', 2026, 1, 4, 'epiphany', s),
      ('AO', 2026, 6, 4, 'corpus_christi', s),
      ('ST', 2026, 12, 21, 'thomas_apostle_patron_of_sao_tome', s),
      ('ST', 2026, 6, 7, 'corpus_christi', s),
      ('TL', 2026, 6, 7, 'corpus_christi', s),
      ('TL', 2026, 5, 17, 'ascension_of_the_lord', s),
      ('CV', 2026, 6, 7, 'corpus_christi', s),
      ('CV', 2026, 1, 4, 'epiphany', s),
      ('MZ', 2026, 1, 4, 'epiphany', s),
      ('MZ', 2026, 5, 17, 'ascension_of_the_lord', s),
      ('GW', 2026, 5, 17, 'ascension_of_the_lord', s),
      ('GW', 2026, 1, 4, 'epiphany', s),
    ];
    for (final (code, y, mo, dd, id, rank) in cases) {
      final l = dayOf(
        d(y, mo, dd),
        santoral,
        rules: rulesOf(code),
        labels: labels,
      );
      expect([l.main.id, l.main.rank], [id, rank], reason: '$code $y-$mo-$dd');
    }
  });

  test(
    'national_proper_always_has_readings nos 7 países de 2026 a 2030',
    () {
      final own = parseReadings(
        File('assets/conteudo/leituras_propias.pt_PT.json').readAsStringSync(),
      );
      final table = {
        ...parseReadings(
          File('assets/conteudo/leituras.json').readAsStringSync(),
        ),
        ...own,
      };
      final falhas = <String>[];
      for (final code in kPortugueseCountries) {
        final r = rulesOf(code);
        for (
          var x = d(2026, 1, 1);
          !x.isAfter(d(2030, 12, 31));
          x = d(x.year, x.month, x.day + 1)
        ) {
          final l = dayOf(x, santoral, rules: r, labels: labels);
          final t = readingsFor(l, table);
          if (t == null || t.isEmpty) falhas.add('$code $x ${l.readingsKey}');
        }
      }
      expect(falhas.take(20), isEmpty, reason: '${falhas.length} dias');
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );

  test(
    'todas as ref de leituras.json convertem sem abreviação desconhecida',
    () {
      final raw =
          jsonDecode(File('assets/conteudo/leituras.json').readAsStringSync())
              as Map<String, dynamic>;
      final book = RegExp(
        r'(?<![A-Za-zÀ-ÿ\d])(\d? ?[A-ZÀ-Ú][A-Za-zÀ-ÿ]*)(?= \d)',
      );
      for (final e in raw.entries) {
        for (final l in e.value['leituras'] as List) {
          for (final f in ['ref', 'refBreve']) {
            final ref = l[f] as String?;
            if (ref == null) continue;
            final out = refPtPt(ref);
            for (final m in book.allMatches(out.split('(R').first)) {
              expect(
                portugueseBookAbbreviations.contains(m[1]),
                isTrue,
                reason: '${e.key}: $ref -> $out (${m[1]})',
              );
            }
          }
        }
      }
    },
  );

  test('refPtPt usa as abreviações de Portugal', () {
    expect(refPtPt('At 2,1-11'), 'Act 2,1-11');
    expect(refPtPt('Rm 8,8-17'), 'Rom 8,8-17');
    expect(refPtPt('1Cor 1,26-31'), '1 Cor 1,26-31');
    expect(refPtPt('Jo 3,16-18'), 'Jo 3,16-18');
    expect(refPtPt('Jn 3,1-10'), 'Jon 3,1-10');
    expect(refPtPt('Sl 22(23),1-6 (R. 1)'), 'Sl 22(23),1-6 (R. 1)');
    expect(readingRefFor(AppLanguage.pt, 'At 2,1'), 'At 2,1');
    expect(readingRefFor(AppLanguage.ptPT, 'At 2,1'), 'Act 2,1');
  });

  test(
    'link das leituras de ptPT é o do Secretariado Nacional de Liturgia',
    () {
      expect(
        readingsUrlFor(AppLanguage.ptPT),
        'https://liturgia.pt/liturgiadiaria/',
      );
      expect(readingsUrlFor(AppLanguage.pt), cnbbUrl);
    },
  );

  test('textos do tempo em pt-PT', () {
    expect(labels.saint('immaculate_heart_of_mary', ''), contains('Imaculado'));
    final b = dayOf(
      d(2027, 1, 10),
      santoral,
      rules: rulesOf('PT'),
      labels: labels,
    );
    expect(b.main.name, 'Batismo do Senhor');
  });

  test(
    'app em ptPT mostra São João de Brito pelo provedor (calendário PT)',
    () async {
      final c = ProviderContainer(
        overrides: await testOverrides(prefs: {'pref.language': 'ptPT'}),
      );
      addTearDown(c.dispose);
      expect(c.read(appLanguageProvider), AppLanguage.ptPT);
      expect(c.read(calendarCountryProvider), 'PT');
      await c.read(santoralProvider.future);
      await c.read(rulesByCodeProvider.future);
      await c.read(santoralNamesPtPtProvider.future);
      await c.read(ptNamesProvider.future);
      final day = c.read(liturgicalDayProvider('2027-02-04'));
      expect(day, isNotNull);
      expect(day!.main.id, 'john_de_britto_priest_and_martyr');
      expect(day.main.name, startsWith('São João de Brito'));
    },
  );
}
