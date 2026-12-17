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

/// Orações sem texto italiano estabelecido, escondidas em italiano.
const hiddenIt = {'consagracao_a_nossa_senhora', 'bendito'};

/// Em italiano a padroeira do Brasil dá lugar à Madonna di Loreto.
const replacedIt = {'nossa_senhora_aparecida': 'nossa_senhora_de_loreto'};

void main() {
  test('contentPath de it lê a pasta it', () {
    expect(
      contentPath('terco.json', AppLanguage.it),
      'assets/conteudo/it/terco.json',
    );
  });

  for (final f in ['terco.json', 'oracoes.json']) {
    test(
      'it/$f tem os mesmos ids do pt (menos as escondidas) e nada vazio',
      () {
        final pt = read('assets/conteudo/$f');
        final pp = read('assets/conteudo/it/$f');
        final esperados = f == 'terco.json'
            ? ids(pt, 'oracoes')
            : [
                for (final i in ids(pt, 'oracoes'))
                  if (!hiddenIt.contains(i)) replacedIt[i] ?? i,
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

  test('it/terco.json: mesmas chaves e 5 mistérios por conjunto', () {
    final pt = read('assets/conteudo/terco.json');
    final pp = read('assets/conteudo/it/terco.json');
    expect(pp.keys.toSet(), pt.keys.toSet());
    for (final s in ['gozosos', 'luminosos', 'dolorosos', 'gloriosos']) {
      expect((pp['misterios'] as Map)[s], hasLength(5));
    }
  });

  test('it/novenas.json: ids do pt com Loreto no lugar de Aparecida', () {
    final pt = ids(read('assets/conteudo/novenas.json'), 'novenas');
    final pj = read('assets/conteudo/it/novenas.json');
    expect(ids(pj, 'novenas'), [for (final i in pt) replacedIt[i] ?? i]);
    for (final n in (pj['novenas'] as List)) {
      expect((n['dias'] as List).length, 9, reason: n['id'] as String);
      expect((n['abertura'] as String).trim(), isNotEmpty);
      expect((n['oracaoFinal'] as String).trim(), isNotEmpty);
    }
    final loreto = (pj['novenas'] as List).firstWhere(
      (n) => n['id'] == 'nossa_senhora_de_loreto',
    );
    expect(loreto['festa'], {'mes': 12, 'dia': 10});
  });

  test('it/santos.json: 366 chaves MMDD e nenhum texto vazio', () {
    final pt = read('assets/conteudo/santos.json');
    final pp = read('assets/conteudo/it/santos.json');
    final mmdd = pp.keys.where((k) => !k.contains('.')).toSet();
    expect(mmdd, pt.keys.toSet());
    expect(mmdd.length, 366);
    for (final e in pp.entries) {
      expect((e.value['nome'] as String).trim(), isNotEmpty, reason: e.key);
      expect((e.value['texto'] as String).trim(), isNotEmpty, reason: e.key);
    }
  });

  test('it: 2 orações escondidas, Loreto no lugar de Aparecida', () {
    final o = read('assets/conteudo/it/oracoes.json');
    final byId = {
      for (final p in (o['oracoes'] as List)) (p as Map)['id']: p['texto'],
    };
    for (final h in hiddenIt) {
      expect(byId.containsKey(h), isFalse, reason: h);
    }
    expect(byId['nossa_senhora_de_loreto'], contains('Loreto'));
    final todo = jsonEncode([
      o,
      read('assets/conteudo/it/novenas.json'),
    ]).toLowerCase();
    expect(todo, isNot(contains('aparecida')));
    // Só os textos (as chaves, como offeringInviteAparecida, ficam).
    final arb = read('lib/l10n/app_it.arb');
    final textos = jsonEncode(arb.values.toList()).toLowerCase();
    expect(textos, isNot(contains('aparecida')));
    expect(arb['offeringInviteAparecida'], contains('Madonna di Loreto'));
  });

  test(
    'a novena de Loreto aparece em italiano com o calendário da Itália',
    () async {
      final c = ProviderContainer(
        overrides: [
          ...await testOverrides(prefs: {kPrefCalendarCountry: 'IT'}),
          appLanguageProvider.overrideWithValue(AppLanguage.it),
        ],
      );
      addTearDown(c.dispose);
      final novenas = await c.read(novenasProvider.future);
      expect(novenas.map((n) => n.id), contains('nossa_senhora_de_loreto'));
    },
  );

  test('o terço em italiano monta com buildRosary nos 3 tipos', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.it),
      ],
    );
    addTearDown(c.dispose);
    final content = await c.read(rosaryContentProvider.future);
    expect(content.prayer('ave_maria').text, startsWith('Ave, o Maria'));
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

  testWidgets('a tela do terço em italiano mostra "Ave, o Maria"', (t) async {
    await pumpApp(
      t,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"gozosos","options":{},"index":27}',
      },
      extra: [appLanguageProvider.overrideWithValue(AppLanguage.it)],
    );
    await t.tap(find.text('Rosario').last);
    await t.pumpAndSettle();
    await t.tap(find.text('Continua il rosario'));
    await t.pumpAndSettle();
    expect(find.textContaining('Ave, o Maria'), findsWidgets);
    expect(find.byType(Scaffold), findsWidgets);
  });
}
