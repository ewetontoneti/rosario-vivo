import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/rosary/rosary_content.dart';
import 'package:rosario_vivo/features/rosary/rosary_script.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fixed_clock.dart';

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

Finder listScroll() => find
    .descendant(of: find.byType(ListView), matching: find.byType(Scrollable))
    .first;

/// Orações sem fonte, escondidas em francês.
const hiddenFr = {'oferecimento_do_dia', 'jesus_manso_e_humilde'};

/// Em francês a padroeira do Brasil dá lugar a Notre-Dame de Lourdes.
const replacedFr = {'nossa_senhora_aparecida': 'nossa_senhora_de_lourdes'};

void main() {
  test('contentPath de fr lê a pasta fr', () {
    expect(
      contentPath('terco.json', AppLanguage.fr),
      'assets/conteudo/fr/terco.json',
    );
  });

  for (final f in ['terco.json', 'oracoes.json']) {
    test(
      'fr/$f tem os mesmos ids do pt (menos as escondidas) e nada vazio',
      () {
        final pt = read('assets/conteudo/$f');
        final pp = read('assets/conteudo/fr/$f');
        final esperados = f == 'terco.json'
            ? ids(pt, 'oracoes')
            : [
                for (final i in ids(pt, 'oracoes'))
                  if (!hiddenFr.contains(i)) replacedFr[i] ?? i,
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

  test('fr/terco.json: mesmas chaves e 5 mistérios por conjunto', () {
    final pt = read('assets/conteudo/terco.json');
    final pp = read('assets/conteudo/fr/terco.json');
    expect(pp.keys.toSet(), pt.keys.toSet());
    for (final s in ['gozosos', 'luminosos', 'dolorosos', 'gloriosos']) {
      expect((pp['misterios'] as Map)[s], hasLength(5));
    }
  });

  test('fr/novenas.json: ids do pt menos Aparecida, e 9 dias', () {
    final pt = ids(read('assets/conteudo/novenas.json'), 'novenas');
    final pj = read('assets/conteudo/fr/novenas.json');
    expect(
      ids(pj, 'novenas'),
      pt.where((i) => i != 'nossa_senhora_aparecida').toList(),
    );
    for (final n in (pj['novenas'] as List)) {
      expect((n['dias'] as List).length, 9, reason: n['id'] as String);
      expect((n['abertura'] as String).trim(), isNotEmpty);
      expect((n['oracaoFinal'] as String).trim(), isNotEmpty);
    }
  });

  test('fr/santos.json: 366 chaves MMDD e nenhum texto vazio', () {
    final pt = read('assets/conteudo/santos.json');
    final pp = read('assets/conteudo/fr/santos.json');
    final mmdd = pp.keys.where((k) => !k.contains('.')).toSet();
    expect(mmdd, pt.keys.toSet());
    expect(mmdd.length, 366);
    for (final e in pp.entries) {
      expect((e.value['nome'] as String).trim(), isNotEmpty, reason: e.key);
      expect((e.value['texto'] as String).trim(), isNotEmpty, reason: e.key);
    }
  });

  test('fr: orações sem fonte escondidas, Lourdes no lugar de Aparecida', () {
    final o = read('assets/conteudo/fr/oracoes.json');
    final byId = {
      for (final p in (o['oracoes'] as List)) (p as Map)['id']: p['texto'],
    };
    for (final h in hiddenFr) {
      expect(byId.containsKey(h), isFalse, reason: h);
    }
    expect(byId['vinde_espirito_santo'], isNot(contains('Prions')));
    expect(byId['vinde_espirito_santo'], contains('Viens, Esprit Saint'));
    expect(byId['nossa_senhora_de_lourdes'], contains('Massabielle'));
    final todo = jsonEncode([
      o,
      read('assets/conteudo/fr/novenas.json'),
    ]).toLowerCase();
    expect(todo, isNot(contains('aparecida')));
  });

  test('o terço em francês monta com buildRosary nos 3 tipos', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.fr),
      ],
    );
    addTearDown(c.dispose);
    final content = await c.read(rosaryContentProvider.future);
    expect(
      content.prayer('ave_maria').text,
      startsWith('Je vous salue, Marie'),
    );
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

  testWidgets('a tela do terço em francês mostra "Je vous salue, Marie"', (
    t,
  ) async {
    await pumpApp(
      t,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"gozosos","options":{},"index":27}',
      },
      extra: [appLanguageProvider.overrideWithValue(AppLanguage.fr)],
    );
    await t.tap(find.text('Chapelet').last);
    await t.pumpAndSettle();
    await t.tap(find.text('Continuer le chapelet'));
    await t.pumpAndSettle();
    expect(find.textContaining('Je vous salue, Marie'), findsWidgets);
    expect(find.byType(Scaffold), findsWidgets);
  });
}
