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

/// Orações escondidas em lituano (lista e motivo em
/// docs/pesquisa/lt/oracoes-lt.md): o `bendito` (devoção brasileira) e as
/// fórmulas tradicionais fixas cujo texto lituano estabelecido não pudemos
/// conferir numa fonte livre.
const hiddenLt = {
  'bendito',
  'consagracao_a_nossa_senhora',
  'oferecimento_do_dia',
  'comunhao_espiritual',
  'gracas_e_louvores',
  'sao_miguel',
  'sao_jose',
  'louvores_divinos',
};

/// Em lituano a padroeira do Brasil dá lugar à Aušros Vartų Gailestingumo
/// Motina (Mãe da Misericórdia da Porta da Aurora, Vilnius).
const replacedLt = {
  'nossa_senhora_aparecida': 'nossa_senhora_da_porta_da_aurora',
};

void main() {
  test('contentPath de lt lê a pasta lt', () {
    expect(
      contentPath('terco.json', AppLanguage.lt),
      'assets/conteudo/lt/terco.json',
    );
  });

  for (final f in ['terco.json', 'oracoes.json']) {
    test(
      'lt/$f tem os mesmos ids do pt (menos as escondidas) e nada vazio',
      () {
        final pt = read('assets/conteudo/$f');
        final lt = read('assets/conteudo/lt/$f');
        final esperados = f == 'terco.json'
            ? ids(pt, 'oracoes')
            : [
                for (final i in ids(pt, 'oracoes'))
                  if (!hiddenLt.contains(i)) replacedLt[i] ?? i,
              ];
        expect(ids(lt, 'oracoes'), esperados);
        var n = 0;
        collectStrings(lt, (s) {
          n++;
          expect(s.trim(), isNotEmpty);
        });
        expect(n, greaterThan(20));
      },
    );
  }

  test('lt/terco.json: mesmas chaves e 5 mistérios por conjunto', () {
    final pt = read('assets/conteudo/terco.json');
    final lt = read('assets/conteudo/lt/terco.json');
    expect(lt.keys.toSet(), pt.keys.toSet());
    for (final s in ['gozosos', 'luminosos', 'dolorosos', 'gloriosos']) {
      expect((lt['misterios'] as Map)[s], hasLength(5));
    }
  });

  test(
    'lt/novenas.json: ids do pt com a Aušros Vartai no lugar de Aparecida',
    () {
      final pt = ids(read('assets/conteudo/novenas.json'), 'novenas');
      final hj = read('assets/conteudo/lt/novenas.json');
      expect(ids(hj, 'novenas'), [for (final i in pt) replacedLt[i] ?? i]);
      for (final n in (hj['novenas'] as List)) {
        expect((n['dias'] as List).length, 9, reason: n['id'] as String);
        expect((n['abertura'] as String).trim(), isNotEmpty);
        expect((n['oracaoFinal'] as String).trim(), isNotEmpty);
      }
      final b = (hj['novenas'] as List).firstWhere(
        (n) => n['id'] == 'nossa_senhora_da_porta_da_aurora',
      );
      // A novena termina na véspera de 16/11 (Aušros Vartų Gailestingumo
      // Motina).
      expect(b['festa'], {'mes': 11, 'dia': 16});
      expect(b['titulo'], contains('Aušros Vartų'));
      // Toda novena tem o encerramento (as orações do fim de cada dia).
      for (final n in (hj['novenas'] as List)) {
        expect((n['encerramento'] as List), isNotEmpty, reason: n['id']);
      }
    },
  );

  test('lt/santos.json: 366 chaves MMDD, próprios de LT, nada vazio', () {
    final pt = read('assets/conteudo/santos.json');
    final lt = read('assets/conteudo/lt/santos.json');
    final mmdd = lt.keys.where((k) => !k.contains('.')).toSet();
    expect(mmdd, pt.keys.toSet());
    expect(mmdd.length, 366);
    for (final e in lt.entries) {
      expect((e.value['nome'] as String).trim(), isNotEmpty, reason: e.key);
      final t = (e.value['texto'] as String).trim();
      expect(t, isNotEmpty, reason: e.key);
      expect(t.length, greaterThan(200), reason: e.key);
    }
    // Todo próprio não facultativo de LT tem o texto do país.
    for (final code in ['LT']) {
      final propio =
          read('assets/conteudo/calendarios/$code.json')['propio'] as List;
      for (final p in propio) {
        if (p['grau'] == 'facultativa') continue;
        // Festa móvel (Cristo Sumo Sacerdote): só a chave do país.
        if (p['mes'] == null) {
          expect(lt.containsKey('$code.${p['id']}'), isTrue, reason: p['id']);
          continue;
        }
        final mmdd =
            '${(p['mes'] as int).toString().padLeft(2, '0')}'
            '${(p['dia'] as int).toString().padLeft(2, '0')}';
        expect(
          lt.containsKey('$code.${p['id']}') || lt.containsKey(mmdd),
          isTrue,
          reason: '$code ${p['id']}',
        );
      }
      expect(lt['1116']['nome'], contains('Gailestingumo Motina'));
    }
  });

  test('lt: orações escondidas, Aušros Vartai no lugar de Aparecida', () {
    final o = read('assets/conteudo/lt/oracoes.json');
    final byId = {
      for (final p in (o['oracoes'] as List)) (p as Map)['id']: p['texto'],
    };
    final titulos = {
      for (final p in (o['oracoes'] as List)) (p as Map)['id']: p['titulo'],
    };
    for (final h in hiddenLt) {
      expect(byId.containsKey(h), isFalse, reason: h);
    }
    expect(
      titulos['nossa_senhora_da_porta_da_aurora'],
      contains('Aušros Vartų'),
    );
    final usadas = {
      for (final p in (o['oracoes'] as List)) (p as Map)['categoria'],
    };
    for (final c in (o['categorias'] as List)) {
      expect(usadas, contains((c as Map)['id']), reason: c['id'] as String);
    }
    final todo = jsonEncode([
      o,
      read('assets/conteudo/lt/novenas.json'),
      read('assets/conteudo/lt/terco.json'),
    ]).toLowerCase();
    expect(todo, isNot(contains('aparecida')));
    final arb = read('lib/l10n/app_lt.arb');
    final textos = jsonEncode(arb.values.toList()).toLowerCase();
    expect(textos, isNot(contains('aparecida')));
    expect(arb['offeringInviteAparecida'], contains('Aušros Vartų'));
    expect(arb['creditsVoices'], contains('ElevenLabs'));
  });

  test(
    'a novena da Aušros Vartų Motina aparece em lituano com o calendário LT',
    () async {
      final c = ProviderContainer(
        overrides: [
          ...await testOverrides(prefs: {kPrefCalendarCountry: 'LT'}),
          appLanguageProvider.overrideWithValue(AppLanguage.lt),
        ],
      );
      addTearDown(c.dispose);
      final novenas = await c.read(novenasProvider.future);
      expect(
        novenas.map((n) => n.id),
        contains('nossa_senhora_da_porta_da_aurora'),
      );
      expect(
        novenas.map((n) => n.id),
        isNot(contains('nossa_senhora_aparecida')),
      );
    },
  );

  test('o terço em lituano monta com buildRosary nos 3 tipos', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.lt),
      ],
    );
    addTearDown(c.dispose);
    final content = await c.read(rosaryContentProvider.future);
    expect(content.prayer('ave_maria').text, startsWith('Sveika, Marija'));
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

  test('a busca sem acentos acha orações em lituano', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.lt),
      ],
    );
    addTearDown(c.dispose);
    final book = await c.read(prayerBookProvider.future);
    List<String> find(String q) => [
      for (final p in book.prayers)
        if (normalize('${p.title} ${p.text}').contains(q)) p.id,
    ];
    expect(find('viespaties angelas'), contains('angelus'));
    expect(find('ausros vartu'), contains('nossa_senhora_da_porta_da_aurora'));
    expect(find('kristaus siela'), contains('alma_de_cristo'));
    expect(find('sveika, karaliene'), contains('salve_rainha'));
    expect(normalize('ąčęėįšųūž ĄČĘĖĮŠŲŪŽ'), 'aceeisuuz aceeisuuz');
  });

  testWidgets('a tela do terço em lituano mostra "Sveika, Marija"', (t) async {
    await pumpApp(
      t,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"gozosos","options":{},"index":27}',
      },
      extra: [appLanguageProvider.overrideWithValue(AppLanguage.lt)],
    );
    await t.tap(find.text('Rožinis').last);
    await t.pumpAndSettle();
    await t.tap(find.textContaining('Tęsti rožinį'));
    await t.pumpAndSettle();
    expect(find.textContaining('Sveika, Marija'), findsWidgets);
    expect(find.byType(Scaffold), findsWidgets);
  });
}
