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

List<String> ids(Map<String, dynamic> j) => [
  for (final p in (j['oracoes'] as List)) (p as Map)['id'] as String,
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

void main() {
  test('contentPath escolhe a pasta pelo idioma', () {
    expect(
      contentPath('terco.json', AppLanguage.pt),
      'assets/conteudo/terco.json',
    );
    expect(
      contentPath('terco.json', AppLanguage.es),
      'assets/conteudo/es/terco.json',
    );
  });

  for (final f in ['terco.json', 'oracoes.json']) {
    test('es/$f tem os mesmos ids do português e nenhum texto vazio', () {
      final pt = read('assets/conteudo/$f');
      final es = read('assets/conteudo/es/$f');
      expect(ids(es), ids(pt));
      var n = 0;
      collectStrings(es, (s) {
        n++;
        expect(s.trim(), isNotEmpty);
      });
      expect(n, greaterThan(20));
    });
  }

  test('es/terco.json tem as mesmas chaves e 5 mistérios por conjunto', () {
    final pt = read('assets/conteudo/terco.json');
    final es = read('assets/conteudo/es/terco.json');
    expect(es.keys.toSet(), pt.keys.toSet());
    for (final s in ['gozosos', 'luminosos', 'dolorosos', 'gloriosos']) {
      expect((es['misterios'] as Map)[s], hasLength(5));
    }
  });

  test('o terço em espanhol monta com buildRosary nos 3 tipos', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.es),
      ],
    );
    addTearDown(c.dispose);
    final content = await c.read(rosaryContentProvider.future);
    expect(content.prayer('ave_maria').text, startsWith('Dios te salve'));
    expect(content.setTitle(MysterySet.gozosos), 'Misterios Gozosos');
    for (final kind in RosaryKind.values) {
      for (final set in MysterySet.values) {
        expect(
          buildRosary(kind, set, const RosaryOptions()),
          isNotEmpty,
          reason: '$kind $set',
        );
      }
    }
    final book = await c.read(prayerBookProvider.future);
    expect(book.prayers.length, 61);
  });

  testWidgets('a tela do terço em espanhol mostra "Dios te salve, María"', (
    t,
  ) async {
    await pumpApp(
      t,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"gozosos","options":{},"index":27}',
      },
      extra: [appLanguageProvider.overrideWithValue(AppLanguage.es)],
    );
    await t.tap(find.text('Rosario').last);
    await t.pumpAndSettle();
    await t.tap(find.text('Continuar el rosario'));
    await t.pumpAndSettle();
    expect(find.textContaining('Dios te salve, María'), findsWidgets);
    expect(find.byType(Scaffold), findsWidgets);
  });
}
