import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/prayers/prayers_content.dart';
import 'package:rosario_vivo/features/rosary/rosary_content.dart';
import 'package:rosario_vivo/features/rosary/rosary_script.dart';

import '../../helpers/app_harness.dart';

Map<String, dynamic> read(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

List<String> ids(Map<String, dynamic> j, String key) => [
  for (final p in (j[key] as List)) (p as Map)['id'] as String,
];

void collectStrings(Object? v, void Function(String) f) {
  if (v is String) f(v);
  if (v is List) {
    for (final e in v) {
      collectStrings(e, f);
    }
  }
  if (v is Map) {
    for (final e in v.values) {
      collectStrings(e, f);
    }
  }
}

/// Orações sem texto italiano estabelecido, escondidas em polonês.
const hiddenPl = {'consagracao_a_nossa_senhora', 'bendito'};

/// Em italiano a padroeira do Brasil dá lugar à Matki Bożej Częstochowskiej.
const replacedPl = {'nossa_senhora_aparecida': 'nossa_senhora_de_czestochowa'};

void main() {
  test('contentPath de it lê a pasta it', () {
    expect(
      contentPath('terco.json', AppLanguage.pl),
      'assets/conteudo/pl/terco.json',
    );
  });

  for (final f in ['terco.json', 'oracoes.json']) {
    test(
      'pl/$f tem os mesmos ids do pt (menos as escondidas) e nada vazio',
      () {
        final pt = read('assets/conteudo/$f');
        final pp = read('assets/conteudo/pl/$f');
        final esperados = f == 'terco.json'
            ? ids(pt, 'oracoes')
            : [
                for (final i in ids(pt, 'oracoes'))
                  if (!hiddenPl.contains(i)) replacedPl[i] ?? i,
              ];
        expect(ids(pp, 'oracoes'), esperados);
        var n = 0;
        collectStrings(pp, (s) {
          n++;
          expect(s.trim(), isNotEmpty);
        });
        expect(n, greaterThan(20));
      },
    );
  }

  test('pl/terco.json: mesmas chaves e 5 mistérios por conjunto', () {
    final pt = read('assets/conteudo/terco.json');
    final pp = read('assets/conteudo/pl/terco.json');
    expect(pp.keys.toSet(), pt.keys.toSet());
    for (final s in ['gozosos', 'luminosos', 'dolorosos', 'gloriosos']) {
      expect((pp['misterios'] as Map)[s], hasLength(5));
    }
  });

  test('pl/novenas.json: ids do pt com Częstochowa no lugar de Aparecida', () {
    final pt = ids(read('assets/conteudo/novenas.json'), 'novenas');
    final pj = read('assets/conteudo/pl/novenas.json');
    expect(ids(pj, 'novenas'), [for (final i in pt) replacedPl[i] ?? i]);
    for (final n in (pj['novenas'] as List)) {
      expect((n['dias'] as List).length, 9, reason: n['id'] as String);
      expect((n['abertura'] as String).trim(), isNotEmpty);
      expect((n['oracaoFinal'] as String).trim(), isNotEmpty);
    }
    final czest = (pj['novenas'] as List).firstWhere(
      (n) => n['id'] == 'nossa_senhora_de_czestochowa',
    );
    expect(czest['festa'], {'mes': 8, 'dia': 26});
  });

  test('pl/santos.json: 366 chaves MMDD e nenhum texto vazio', () {
    final pt = read('assets/conteudo/santos.json');
    final pp = read('assets/conteudo/pl/santos.json');
    final mmdd = pp.keys.where((k) => !k.contains('.')).toSet();
    expect(mmdd, pt.keys.toSet());
    expect(mmdd.length, 366);
    for (final e in pp.entries) {
      expect((e.value['nome'] as String).trim(), isNotEmpty, reason: e.key);
      expect((e.value['texto'] as String).trim(), isNotEmpty, reason: e.key);
    }
  });

  test('pl: 2 orações escondidas, Częstochowa no lugar de Aparecida', () {
    final o = read('assets/conteudo/pl/oracoes.json');
    final byId = {
      for (final p in (o['oracoes'] as List)) (p as Map)['id']: p['texto'],
    };
    final titulos = {
      for (final p in (o['oracoes'] as List)) (p as Map)['id']: p['titulo'],
    };
    for (final h in hiddenPl) {
      expect(byId.containsKey(h), isFalse, reason: h);
    }
    expect(titulos['nossa_senhora_de_czestochowa'], contains('Częstochowskiej'));
    expect(byId['nossa_senhora_de_czestochowa'], contains('Królowo Polski'));
    final todo = jsonEncode([
      o,
      read('assets/conteudo/pl/novenas.json'),
    ]).toLowerCase();
    expect(todo, isNot(contains('aparecida')));
    // Só os textos (as chaves, como offeringInviteAparecida, ficam).
    final arb = read('lib/l10n/app_pl.arb');
    final textos = jsonEncode(arb.values.toList()).toLowerCase();
    expect(textos, isNot(contains('aparecida')));
    expect(arb['offeringInviteAparecida'], contains('Częstochowska'));
  });

  test(
    'a novena de Częstochowa aparece em polonês com o calendário da Polônia',
    () async {
      final c = ProviderContainer(
        overrides: [
          ...await testOverrides(prefs: {kPrefCalendarCountry: 'PL'}),
          appLanguageProvider.overrideWithValue(AppLanguage.pl),
        ],
      );
      addTearDown(c.dispose);
      final novenas = await c.read(novenasProvider.future);
      expect(
        novenas.map((n) => n.id),
        contains('nossa_senhora_de_czestochowa'),
      );
    },
  );

  test('o terço em polonês monta com buildRosary nos 3 tipos', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.pl),
      ],
    );
    addTearDown(c.dispose);
    final content = await c.read(rosaryContentProvider.future);
    expect(content.prayer('ave_maria').text, startsWith('Zdrowaś Maryjo'));
    for (final kind in RosaryKind.values) {
      for (final set in MysterySet.values) {
        expect(
          buildRosary(kind, set, const RosaryOptions()),
          isNotEmpty,
          reason: '$kind $set',
        );
      }
    }
  });

  testWidgets('a tela do terço em polonês mostra "Zdrowaś Maryjo"', (t) async {
    await pumpApp(
      t,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"gozosos","options":{},"index":27}',
      },
      extra: [appLanguageProvider.overrideWithValue(AppLanguage.pl)],
    );
    await t.tap(find.text('Różaniec').last);
    await t.pumpAndSettle();
    await t.tap(find.text('Kontynuuj różaniec'));
    await t.pumpAndSettle();
    expect(find.textContaining('Zdrowaś Maryjo'), findsWidgets);
    expect(find.byType(Scaffold), findsWidgets);
  });
}
