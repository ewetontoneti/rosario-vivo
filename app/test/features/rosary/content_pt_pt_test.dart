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

void main() {
  test('contentPath de ptPT lê a pasta pt_PT', () {
    expect(
      contentPath('terco.json', AppLanguage.ptPT),
      'assets/conteudo/pt_PT/terco.json',
    );
  });

  for (final f in ['terco.json', 'oracoes.json']) {
    test('pt_PT/$f tem os mesmos ids do pt e nenhum texto vazio', () {
      final pt = read('assets/conteudo/$f');
      final pp = read('assets/conteudo/pt_PT/$f');
      expect(ids(pp, 'oracoes'), ids(pt, 'oracoes'));
      var n = 0;
      collectStrings(pp, (s) {
        n++;
        expect(s.trim(), isNotEmpty);
      });
      expect(n, greaterThan(20));
    });
  }

  test('pt_PT/terco.json: mesmas chaves e 5 mistérios por conjunto', () {
    final pt = read('assets/conteudo/terco.json');
    final pp = read('assets/conteudo/pt_PT/terco.json');
    expect(pp.keys.toSet(), pt.keys.toSet());
    for (final s in ['gozosos', 'luminosos', 'dolorosos', 'gloriosos']) {
      expect((pp['misterios'] as Map)[s], hasLength(5));
    }
  });

  test('pt_PT/novenas.json: ids do pt e 9 dias', () {
    final pt = ids(read('assets/conteudo/novenas.json'), 'novenas');
    final pj = read('assets/conteudo/pt_PT/novenas.json');
    expect(ids(pj, 'novenas').toSet().containsAll(pt), isTrue);
    for (final n in (pj['novenas'] as List)) {
      expect((n['dias'] as List).length, 9, reason: n['id'] as String);
      expect((n['abertura'] as String).trim(), isNotEmpty);
      expect((n['oracaoFinal'] as String).trim(), isNotEmpty);
    }
  });

  test('pt_PT/santos.json: 366 chaves MMDD e nenhum texto vazio', () {
    final pt = read('assets/conteudo/santos.json');
    final pp = read('assets/conteudo/pt_PT/santos.json');
    final mmdd = pp.keys.where((k) => !k.contains('.')).toSet();
    expect(mmdd, pt.keys.toSet());
    expect(mmdd.length, 366);
    for (final e in pp.entries) {
      expect((e.value['nome'] as String).trim(), isNotEmpty, reason: e.key);
      expect((e.value['texto'] as String).trim(), isNotEmpty, reason: e.key);
    }
  });

  test('o terço em Portugal monta com buildRosary nos 3 tipos', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.ptPT),
      ],
    );
    addTearDown(c.dispose);
    final content = await c.read(rosaryContentProvider.future);
    expect(
      content.prayer('ave_maria').text,
      startsWith('Avé Maria, cheia de graça'),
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

  testWidgets('a tela do terço em Portugal mostra "Avé-Maria"', (t) async {
    await pumpApp(
      t,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"gozosos","options":{},"index":27}',
      },
      extra: [appLanguageProvider.overrideWithValue(AppLanguage.ptPT)],
    );
    await t.tap(find.text('Terço').last);
    await t.pumpAndSettle();
    await t.tap(find.text('Continuar o terço'));
    await t.pumpAndSettle();
    expect(find.textContaining('Avé-Maria'), findsWidgets);
    expect(find.byType(Scaffold), findsWidgets);
  });

  testWidgets('PT, 13/5: o cartão do santo mostra Fátima', (t) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2027, 5, 13, 9)),
      prefs: {'pref.language': 'ptPT', 'pref.calendarCountry': 'PT'},
    );
    expect(find.textContaining('Fátima'), findsWidgets);
    expect(find.byType(Scrollable), findsWidgets);
  });
}
