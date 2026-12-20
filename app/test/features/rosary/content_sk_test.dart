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

/// Orações escondidas em eslovaco (lista e motivo em
/// docs/pesquisa/sk/oracoes-sk.md): o `bendito` (devoção brasileira) e as
/// fórmulas tradicionais fixas cujo texto eslovaco estabelecido não pudemos
/// conferir numa fonte livre.
const hiddenSk = {
  'bendito',
  'consagracao_a_nossa_senhora',
  'oferecimento_do_dia',
  'comunhao_espiritual',
  'gracas_e_louvores',
};

/// Em eslovaco a padroeira do Brasil dá lugar à Sedembolestná Panna Mária,
/// padroeira da Eslováquia.
const replacedSk = {'nossa_senhora_aparecida': 'nossa_senhora_das_dores'};

void main() {
  test('contentPath de sk lê a pasta sk', () {
    expect(
      contentPath('terco.json', AppLanguage.sk),
      'assets/conteudo/sk/terco.json',
    );
  });

  for (final f in ['terco.json', 'oracoes.json']) {
    test(
      'sk/$f tem os mesmos ids do pt (menos as escondidas) e nada vazio',
      () {
        final pt = read('assets/conteudo/$f');
        final sk = read('assets/conteudo/sk/$f');
        final esperados = f == 'terco.json'
            ? ids(pt, 'oracoes')
            : [
                for (final i in ids(pt, 'oracoes'))
                  if (!hiddenSk.contains(i)) replacedSk[i] ?? i,
              ];
        expect(ids(sk, 'oracoes'), esperados);
        var n = 0;
        collectStrings(sk, (s) {
          n++;
          expect(s.trim(), isNotEmpty);
        });
        expect(n, greaterThan(20));
      },
    );
  }

  test('sk/terco.json: mesmas chaves e 5 mistérios por conjunto', () {
    final pt = read('assets/conteudo/terco.json');
    final sk = read('assets/conteudo/sk/terco.json');
    expect(sk.keys.toSet(), pt.keys.toSet());
    for (final s in ['gozosos', 'luminosos', 'dolorosos', 'gloriosos']) {
      expect((sk['misterios'] as Map)[s], hasLength(5));
    }
  });

  test(
    'sk/novenas.json: ids do pt com a Sedembolestná no lugar de Aparecida',
    () {
      final pt = ids(read('assets/conteudo/novenas.json'), 'novenas');
      final hj = read('assets/conteudo/sk/novenas.json');
      expect(ids(hj, 'novenas'), [for (final i in pt) replacedSk[i] ?? i]);
      for (final n in (hj['novenas'] as List)) {
        expect((n['dias'] as List).length, 9, reason: n['id'] as String);
        expect((n['abertura'] as String).trim(), isNotEmpty);
        expect((n['oracaoFinal'] as String).trim(), isNotEmpty);
      }
      final b = (hj['novenas'] as List).firstWhere(
        (n) => n['id'] == 'nossa_senhora_das_dores',
      );
      // A novena termina na véspera de 15/9 (Sedembolestná Panna Mária).
      expect(b['festa'], {'mes': 9, 'dia': 15});
      expect(b['titulo'], contains('Sedembolestn'));
    },
  );

  test('sk/santos.json: 366 chaves MMDD, próprios de SK, nada vazio', () {
    final pt = read('assets/conteudo/santos.json');
    final sk = read('assets/conteudo/sk/santos.json');
    final mmdd = sk.keys.where((k) => !k.contains('.')).toSet();
    expect(mmdd, pt.keys.toSet());
    expect(mmdd.length, 366);
    for (final e in sk.entries) {
      expect((e.value['nome'] as String).trim(), isNotEmpty, reason: e.key);
      final t = (e.value['texto'] as String).trim();
      expect(t, isNotEmpty, reason: e.key);
      expect(t.length, greaterThan(200), reason: e.key);
    }
    // Todo próprio não facultativo de SK tem o texto do país.
    for (final code in ['SK']) {
      final propio =
          read('assets/conteudo/calendarios/$code.json')['propio'] as List;
      for (final p in propio) {
        if (p['grau'] == 'facultativa') continue;
        // Festa móvel (Cristo Sumo Sacerdote): só a chave do país.
        if (p['mes'] == null) {
          expect(sk.containsKey('$code.${p['id']}'), isTrue, reason: p['id']);
          continue;
        }
        final mmdd =
            '${(p['mes'] as int).toString().padLeft(2, '0')}'
            '${(p['dia'] as int).toString().padLeft(2, '0')}';
        expect(
          sk.containsKey('$code.${p['id']}') || sk.containsKey(mmdd),
          isTrue,
          reason: '$code ${p['id']}',
        );
      }
      expect(sk.containsKey('$code.our_lady_of_sorrows'), isTrue);
    }
  });

  test('sk: orações escondidas, Sedembolestná no lugar de Aparecida', () {
    final o = read('assets/conteudo/sk/oracoes.json');
    final byId = {
      for (final p in (o['oracoes'] as List)) (p as Map)['id']: p['texto'],
    };
    final titulos = {
      for (final p in (o['oracoes'] as List)) (p as Map)['id']: p['titulo'],
    };
    for (final h in hiddenSk) {
      expect(byId.containsKey(h), isFalse, reason: h);
    }
    expect(titulos['nossa_senhora_das_dores'], contains('Sedembolestn'));
    final usadas = {
      for (final p in (o['oracoes'] as List)) (p as Map)['categoria'],
    };
    for (final c in (o['categorias'] as List)) {
      expect(usadas, contains((c as Map)['id']), reason: c['id'] as String);
    }
    final todo = jsonEncode([
      o,
      read('assets/conteudo/sk/novenas.json'),
      read('assets/conteudo/sk/terco.json'),
    ]).toLowerCase();
    expect(todo, isNot(contains('aparecida')));
    final arb = read('lib/l10n/app_sk.arb');
    final textos = jsonEncode(arb.values.toList()).toLowerCase();
    expect(textos, isNot(contains('aparecida')));
    expect(arb['offeringInviteAparecida'], contains('Sedembolestn'));
    expect(arb['creditsVoices'], contains('ElevenLabs'));
  });

  test(
    'a novena da Sedembolestná aparece em eslovaco com o calendário SK',
    () async {
      final c = ProviderContainer(
        overrides: [
          ...await testOverrides(prefs: {kPrefCalendarCountry: 'SK'}),
          appLanguageProvider.overrideWithValue(AppLanguage.sk),
        ],
      );
      addTearDown(c.dispose);
      final novenas = await c.read(novenasProvider.future);
      expect(novenas.map((n) => n.id), contains('nossa_senhora_das_dores'));
      expect(
        novenas.map((n) => n.id),
        isNot(contains('nossa_senhora_aparecida')),
      );
    },
  );

  test('o terço em eslovaco monta com buildRosary nos 3 tipos', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.sk),
      ],
    );
    addTearDown(c.dispose);
    final content = await c.read(rosaryContentProvider.future);
    expect(content.prayer('ave_maria').text, startsWith('Zdravas, Mária'));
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

  test('a busca sem acentos acha orações em eslovaco', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.sk),
      ],
    );
    addTearDown(c.dispose);
    final book = await c.read(prayerBookProvider.future);
    List<String> find(String q) => [
      for (final p in book.prayers)
        if (normalize('${p.title} ${p.text}').contains(q)) p.id,
    ];
    expect(find('anjel pana'), contains('angelus'));
    expect(find('sedembolestna'), contains('nossa_senhora_das_dores'));
    expect(find('dusa kristova'), contains('alma_de_cristo'));
    expect(find('zdravas, kralovna'), contains('salve_rainha'));
    expect(
      normalize('áäčďéíĺľňóôŕšťúýž ÁÄČĎÉÍĹĽŇÓÔŔŠŤÚÝŽ'),
      'aacdeillnoorstuyz aacdeillnoorstuyz',
    );
  });

  testWidgets('a tela do terço em eslovaco mostra "Zdravas, Mária"', (t) async {
    await pumpApp(
      t,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"gozosos","options":{},"index":27}',
      },
      extra: [appLanguageProvider.overrideWithValue(AppLanguage.sk)],
    );
    await t.tap(find.text('Ruženec').last);
    await t.pumpAndSettle();
    await t.tap(find.textContaining('Pokračovať v ruženci'));
    await t.pumpAndSettle();
    expect(find.textContaining('Zdravas, Mária'), findsWidgets);
    expect(find.byType(Scaffold), findsWidgets);
  });
}
