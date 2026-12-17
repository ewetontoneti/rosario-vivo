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
  test('contentPath escolhe a pasta pelo idioma', () {
    expect(
      contentPath('terco.json', AppLanguage.en),
      'assets/conteudo/en/terco.json',
    );
    expect(
      contentPath('terco.json', AppLanguage.es),
      'assets/conteudo/es/terco.json',
    );
    expect(
      contentPath('terco.json', AppLanguage.pt),
      'assets/conteudo/terco.json',
    );
  });

  for (final f in ['terco.json', 'oracoes.json']) {
    test('en/$f tem os mesmos ids do português e nenhum texto vazio', () {
      final pt = read('assets/conteudo/$f');
      final en = read('assets/conteudo/en/$f');
      expect(ids(en, 'oracoes'), ids(pt, 'oracoes'));
      var n = 0;
      collectStrings(en, (s) {
        n++;
        expect(s.trim(), isNotEmpty);
      });
      expect(n, greaterThan(20));
    });
  }

  test('en/terco.json tem as mesmas chaves e 5 mistérios por conjunto', () {
    final pt = read('assets/conteudo/terco.json');
    final en = read('assets/conteudo/en/terco.json');
    expect(en.keys.toSet(), pt.keys.toSet());
    for (final s in ['gozosos', 'luminosos', 'dolorosos', 'gloriosos']) {
      expect((en['misterios'] as Map)[s], hasLength(5));
    }
  });

  test('en/novenas.json: ids do pt (próprias de país vêm a mais), 9 dias', () {
    final pt = ids(read('assets/conteudo/novenas.json'), 'novenas');
    final enJson = read('assets/conteudo/en/novenas.json');
    final en = ids(enJson, 'novenas');
    expect(en.take(pt.length).toList(), pt);
    expect(en.toSet().containsAll(pt), isTrue);
    for (final n in (enJson['novenas'] as List)) {
      expect((n['dias'] as List).length, 9, reason: n['id'] as String);
      expect((n['abertura'] as String).trim(), isNotEmpty);
      expect((n['oracaoFinal'] as String).trim(), isNotEmpty);
    }
  });

  test('en/santos.json: 366 chaves MMDD e as próprias dos 16 países', () {
    final pt = read('assets/conteudo/santos.json');
    final en = read('assets/conteudo/en/santos.json');
    final mmdd = en.keys.where((k) => !k.contains('.')).toSet();
    expect(mmdd, pt.keys.toSet());
    expect(mmdd.length, 366);
    for (final e in en.entries) {
      expect((e.value['nome'] as String).trim(), isNotEmpty, reason: e.key);
      expect((e.value['texto'] as String).trim(), isNotEmpty, reason: e.key);
    }
    for (final c in kEnglishCountries) {
      final own = en.keys.where((k) => k.startsWith('$c.'));
      expect(own, isNotEmpty, reason: c);
    }
  });

  test('o terço em inglês monta com buildRosary nos 3 tipos', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.en),
      ],
    );
    addTearDown(c.dispose);
    final content = await c.read(rosaryContentProvider.future);
    expect(
      content.prayer('ave_maria').text,
      startsWith('Hail, Mary, full of grace'),
    );
    expect(content.setTitle(MysterySet.gozosos), contains('Joyful'));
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

  testWidgets('a tela do terço em inglês mostra "Hail, Mary, full of grace"', (
    t,
  ) async {
    await pumpApp(
      t,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"gozosos","options":{},"index":27}',
      },
      extra: [appLanguageProvider.overrideWithValue(AppLanguage.en)],
    );
    await t.tap(find.text('Rosary').last);
    await t.pumpAndSettle();
    await t.tap(find.text('Continue the rosary'));
    await t.pumpAndSettle();
    expect(find.textContaining('Hail, Mary, full of grace'), findsWidgets);
    expect(find.byType(Scaffold), findsWidgets);
  });

  testWidgets('IE, 17/3: o cartão do santo mostra São Patrício', (t) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2027, 3, 17, 9)),
      prefs: {'pref.language': 'en', 'pref.calendarCountry': 'IE'},
    );
    expect(find.text('Saint Patrick, Bishop'), findsWidgets);
    expect(find.byType(Scrollable), findsWidgets);
  });
}
