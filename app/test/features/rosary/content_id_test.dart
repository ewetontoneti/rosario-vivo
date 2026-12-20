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

/// Orações de fórmula fixa sem texto indonésio estabelecido e livre (lista e
/// fontes em docs/pesquisa/id/oracoes-id.md), escondidas em indonésio, mais
/// o `bendito` (devoção brasileira).
const hiddenId = {
  'bendito',
  'consagracao_a_nossa_senhora',
  'o_maria_concebida',
  'oferecimento_do_dia',
  'comunhao_espiritual',
  'gracas_e_louvores',
  'louvores_divinos',
  'sao_miguel',
  'sao_jose',
  'jesus_manso_e_humilde',
  'te_deum',
  'magnificat',
  'oracao_do_anjo_de_fatima',
};

/// Em indonésio a padroeira do Brasil dá lugar à Assunção (15/8).
const replacedId = {'nossa_senhora_aparecida': 'bunda_maria_diangkat_ke_surga'};

void main() {
  test('contentPath de id lê a pasta id', () {
    expect(
      contentPath('terco.json', AppLanguage.id),
      'assets/conteudo/id/terco.json',
    );
  });

  for (final f in ['terco.json', 'oracoes.json']) {
    test('id/$f tem os ids do pt (menos as escondidas) e nada vazio', () {
      final pt = read('assets/conteudo/$f');
      final pp = read('assets/conteudo/id/$f');
      final esperados = f == 'terco.json'
          ? ids(pt, 'oracoes')
          : [
              for (final i in ids(pt, 'oracoes'))
                if (!hiddenId.contains(i)) replacedId[i] ?? i,
            ];
      expect(ids(pp, 'oracoes'), esperados);
      var n = 0;
      collectStrings(pp, (s) {
        n++;
        expect(s.trim(), isNotEmpty);
      });
      expect(n, greaterThan(20));
    });
  }

  test('id/terco.json: mesmas chaves e 5 mistérios por conjunto', () {
    final pt = read('assets/conteudo/terco.json');
    final pp = read('assets/conteudo/id/terco.json');
    expect(pp.keys.toSet(), pt.keys.toSet());
    for (final s in ['gozosos', 'luminosos', 'dolorosos', 'gloriosos']) {
      expect((pp['misterios'] as Map)[s], hasLength(5));
    }
  });

  test('id/novenas.json: ids do pt com a Assunção no lugar de Aparecida', () {
    final pt = ids(read('assets/conteudo/novenas.json'), 'novenas');
    final pj = read('assets/conteudo/id/novenas.json');
    expect(ids(pj, 'novenas'), [for (final i in pt) replacedId[i] ?? i]);
    for (final n in (pj['novenas'] as List)) {
      expect((n['dias'] as List).length, 9, reason: n['id'] as String);
      expect((n['abertura'] as String).trim(), isNotEmpty);
      expect((n['oracaoFinal'] as String).trim(), isNotEmpty);
    }
    final a = (pj['novenas'] as List).firstWhere(
      (n) => n['id'] == 'bunda_maria_diangkat_ke_surga',
    );
    expect(a['festa'], {'mes': 8, 'dia': 15});
  });

  test('id/santos.json: 366 chaves MMDD, o próprio da ID e nada vazio', () {
    final pt = read('assets/conteudo/santos.json');
    final pp = read('assets/conteudo/id/santos.json');
    final mmdd = pp.keys.where((k) => !k.contains('.')).toSet();
    expect(mmdd, pt.keys.toSet());
    expect(mmdd.length, 366);
    expect(pp.keys.where((k) => k.startsWith('ID.')), hasLength(3));
    for (final e in pp.entries) {
      expect((e.value['nome'] as String).trim(), isNotEmpty, reason: e.key);
      expect((e.value['texto'] as String).trim(), isNotEmpty, reason: e.key);
    }
  });

  test('id: orações escondidas, Assunção no lugar de Aparecida', () {
    final o = read('assets/conteudo/id/oracoes.json');
    final byId = {
      for (final p in (o['oracoes'] as List)) (p as Map)['id']: p['texto'],
    };
    for (final h in hiddenId) {
      expect(byId.containsKey(h), isFalse, reason: h);
    }
    expect(byId['bunda_maria_diangkat_ke_surga'], contains('diangkat ke surga'));
    final usadas = {
      for (final p in (o['oracoes'] as List)) (p as Map)['categoria'],
    };
    for (final c in (o['categorias'] as List)) {
      expect(usadas, contains((c as Map)['id']), reason: c['id'] as String);
    }
    final todo = jsonEncode([
      o,
      read('assets/conteudo/id/novenas.json'),
      read('assets/conteudo/id/santos.json'),
    ]).toLowerCase();
    expect(todo, isNot(contains('aparecida')));
    final arb = read('lib/l10n/app_id.arb');
    final textos = jsonEncode(arb.values.toList()).toLowerCase();
    expect(textos, isNot(contains('aparecida')));
    expect(arb['offeringInviteAparecida'], contains('diangkat ke surga'));
    expect(arb['creditsVoices'], contains('ElevenLabs'));
  });

  test('a novena da Assunção aparece em indonésio fora do Brasil', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(prefs: {kPrefCalendarCountry: 'ID'}),
        appLanguageProvider.overrideWithValue(AppLanguage.id),
      ],
    );
    addTearDown(c.dispose);
    final novenas = await c.read(novenasProvider.future);
    expect(novenas.map((n) => n.id), contains('bunda_maria_diangkat_ke_surga'));
    expect(novenas, hasLength(15));
  });

  test('o terço em indonésio monta com buildRosary em todos os tipos', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.id),
      ],
    );
    addTearDown(c.dispose);
    final content = await c.read(rosaryContentProvider.future);
    expect(content.prayer('ave_maria').text, startsWith('Salam Maria'));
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

  test('a busca por "salam maria" acha a Ave-Maria em indonésio', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.id),
      ],
    );
    addTearDown(c.dispose);
    final book = await c.read(prayerBookProvider.future);
    final achou = book.prayers.where(
      (p) => normalize('${p.title} ${p.text}').contains('salam maria'),
    );
    expect(achou.map((p) => p.id), contains('ave_maria'));
  });

  testWidgets('a tela do terço em indonésio mostra "Salam Maria"', (t) async {
    await pumpApp(
      t,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"gozosos","options":{},"index":27}',
      },
      extra: [appLanguageProvider.overrideWithValue(AppLanguage.id)],
    );
    await t.tap(find.text('Rosario').last);
    await t.pumpAndSettle();
    await t.tap(find.textContaining('Lanjutkan rosario'));
    await t.pumpAndSettle();
    expect(find.textContaining('Salam Maria'), findsWidgets);
    expect(find.byType(Scaffold), findsWidgets);
  });
}
