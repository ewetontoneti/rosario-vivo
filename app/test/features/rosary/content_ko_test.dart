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

/// Orações tradicionais de fórmula fixa sem texto coreano estabelecido em
/// fonte livre (só teríamos tradução nossa), escondidas em coreano, mais o
/// `bendito` (devoção brasileira). Lista em docs/pesquisa/ko/oracoes-ko.md.
const hiddenKo = {
  'lembrai_vos',
  'alma_de_cristo',
  'comunhao_espiritual',
  'oracao_do_anjo_de_fatima',
  'gracas_e_louvores',
  'santo_anjo',
  'sao_miguel',
  'sao_jose',
  'bendito',
  'louvores_divinos',
  'oracao_de_sao_francisco',
  'jesus_manso_e_humilde',
  // A oração da padroeira do Brasil sai; a padroeira da Igreja na Coreia (a
  // Imaculada Conceição) já tem a novena `imaculada_conceicao`, e a única
  // oração coreana dela é a coleta do Missal (texto com direito autoral).
  'nossa_senhora_aparecida',
};

/// Na lista de novenas, Aparecida dá lugar aos Santos Mártires da Coreia.
const replacedKo = {'nossa_senhora_aparecida': 'martires_da_coreia'};

void main() {
  test('contentPath de ko lê a pasta ko', () {
    expect(
      contentPath('terco.json', AppLanguage.ko),
      'assets/conteudo/ko/terco.json',
    );
  });

  for (final f in ['terco.json', 'oracoes.json']) {
    test(
      'ko/$f tem os mesmos ids do pt (menos as escondidas) e nada vazio',
      () {
        final pt = read('assets/conteudo/$f');
        final pp = read('assets/conteudo/ko/$f');
        final esperados = f == 'terco.json'
            ? ids(pt, 'oracoes')
            : [
                for (final i in ids(pt, 'oracoes'))
                  if (!hiddenKo.contains(i)) i,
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

  test('ko/terco.json: mesmas chaves e 5 mistérios por conjunto', () {
    final pt = read('assets/conteudo/terco.json');
    final pp = read('assets/conteudo/ko/terco.json');
    expect(pp.keys.toSet(), pt.keys.toSet());
    for (final s in ['gozosos', 'luminosos', 'dolorosos', 'gloriosos']) {
      expect((pp['misterios'] as Map)[s], hasLength(5));
    }
  });

  test('ko/novenas.json: ids do pt com os Mártires da Coreia', () {
    final pt = ids(read('assets/conteudo/novenas.json'), 'novenas');
    final pj = read('assets/conteudo/ko/novenas.json');
    expect(ids(pj, 'novenas'), [for (final i in pt) replacedKo[i] ?? i]);
    for (final n in (pj['novenas'] as List)) {
      expect((n['dias'] as List).length, 9, reason: n['id'] as String);
      expect((n['abertura'] as String).trim(), isNotEmpty);
      expect((n['oracaoFinal'] as String).trim(), isNotEmpty);
    }
    final m = (pj['novenas'] as List).firstWhere(
      (n) => n['id'] == 'martires_da_coreia',
    );
    // A novena termina na solenidade de 20/9: vai de 11 a 19 de setembro.
    expect(m['festa'], {'mes': 9, 'dia': 20});
    expect(m['titulo'], contains('순교'));
    final ic = (pj['novenas'] as List).firstWhere(
      (n) => n['id'] == 'imaculada_conceicao',
    );
    expect(ic['titulo'], contains('한국 교회의 수호자'));
  });

  test('ko/santos.json: 366 chaves MMDD e nenhum texto vazio', () {
    final pt = read('assets/conteudo/santos.json');
    final pp = read('assets/conteudo/ko/santos.json');
    final mmdd = pp.keys.where((k) => !k.contains('.')).toSet();
    expect(mmdd, pt.keys.toSet());
    expect(mmdd.length, 366);
    for (final e in pp.entries) {
      expect((e.value['nome'] as String).trim(), isNotEmpty, reason: e.key);
      expect((e.value['texto'] as String).trim(), isNotEmpty, reason: e.key);
      // Texto curto, como nos outros idiomas (Hangul é mais denso).
      expect(
        (e.value['texto'] as String).length,
        inInclusiveRange(80, 600),
        reason: e.key,
      );
    }
    expect(pp['0920']['nome'], startsWith('성 김대건 안드레아'));
    expect(pp['1208']['texto'], contains('수호'));
  });

  test('ko: orações escondidas e nada de Aparecida', () {
    final o = read('assets/conteudo/ko/oracoes.json');
    final byId = {
      for (final p in (o['oracoes'] as List)) (p as Map)['id']: p['texto'],
    };
    for (final h in hiddenKo) {
      expect(byId.containsKey(h), isFalse, reason: h);
    }
    // Nenhuma categoria fica vazia depois de esconder as orações.
    final usadas = {
      for (final p in (o['oracoes'] as List)) (p as Map)['categoria'],
    };
    for (final c in (o['categorias'] as List)) {
      expect(usadas, contains((c as Map)['id']), reason: c['id'] as String);
    }
    final todo = jsonEncode([
      o,
      read('assets/conteudo/ko/novenas.json'),
      read('assets/conteudo/ko/terco.json'),
    ]).toLowerCase();
    expect(todo, isNot(contains('aparecida')));
    // Só os textos (as chaves, como offeringInviteAparecida, ficam).
    final arb = read('lib/l10n/app_ko.arb');
    final textos = jsonEncode(arb.values.toList()).toLowerCase();
    expect(textos, isNot(contains('aparecida')));
    expect(textos, isNot(contains('rosário')));
    expect(arb['offeringInviteAparecida'], contains('원죄 없이 잉태되신'));
    expect(arb['creditsVoices'], contains('ElevenLabs'));
  });

  test(
    'a novena dos Mártires aparece em coreano com o calendário da Coreia',
    () async {
      final c = ProviderContainer(
        overrides: [
          ...await testOverrides(prefs: {kPrefCalendarCountry: 'KR'}),
          appLanguageProvider.overrideWithValue(AppLanguage.ko),
        ],
      );
      addTearDown(c.dispose);
      final novenas = await c.read(novenasProvider.future);
      expect(novenas.map((n) => n.id), contains('martires_da_coreia'));
      expect(
        novenas.map((n) => n.id),
        isNot(contains('nossa_senhora_aparecida')),
      );
    },
  );

  test('o terço em coreano monta com buildRosary nos 3 tipos', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.ko),
      ],
    );
    addTearDown(c.dispose);
    final content = await c.read(rosaryContentProvider.future);
    expect(content.prayer('ave_maria').text, startsWith('은총이 가득하신 마리아님'));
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

  test('a busca em Hangul acha o 성모송 e o 주님의 기도', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.ko),
      ],
    );
    addTearDown(c.dispose);
    final book = await c.read(prayerBookProvider.future);
    List<String> busca(String q) => [
      for (final p in book.prayers)
        if (normalize('${p.title} ${p.text}').contains(normalize(q))) p.id,
    ];
    expect(busca('성모송'), contains('ave_maria'));
    expect(busca('은총이 가득하신'), contains('ave_maria'));
    expect(busca('주님의 기도'), contains('pai_nosso'));
    // Hangul não tem acento: normalize não muda as sílabas.
    expect(normalize('은총이 가득하신 마리아님'), '은총이 가득하신 마리아님');
  });

  testWidgets('a tela do terço em coreano mostra o 성모송', (t) async {
    await pumpApp(
      t,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"gozosos","options":{},"index":27}',
      },
      extra: [appLanguageProvider.overrideWithValue(AppLanguage.ko)],
    );
    await t.tap(find.text('묵주기도').last);
    await t.pumpAndSettle();
    await t.tap(find.textContaining('묵주기도 이어서'));
    await t.pumpAndSettle();
    expect(find.textContaining('은총이 가득하신 마리아님'), findsWidgets);
    expect(find.byType(Scaffold), findsWidgets);
  });
}
