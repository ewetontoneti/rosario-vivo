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

/// Orações tradicionais de fórmula fixa sem texto vietnamita estabelecido
/// em fonte livre (lista em docs/pesquisa/vi/oracoes-vi.md), escondidas em
/// vietnamita, mais o `bendito` (devoção brasileira).
const hiddenVi = {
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
  'magnificat',
  'te_deum',
  'alma_de_cristo',
  'oracao_do_anjo_de_fatima',
};

/// Em vietnamita a padroeira do Brasil dá lugar a Đức Mẹ La Vang.
const replacedVi = {'nossa_senhora_aparecida': 'duc_me_la_vang'};

void main() {
  test('contentPath de vi lê a pasta vi', () {
    expect(
      contentPath('terco.json', AppLanguage.vi),
      'assets/conteudo/vi/terco.json',
    );
  });

  for (final f in ['terco.json', 'oracoes.json']) {
    test(
      'vi/$f tem os mesmos ids do pt (menos as escondidas) e nada vazio',
      () {
        final pt = read('assets/conteudo/$f');
        final pp = read('assets/conteudo/vi/$f');
        final esperados = f == 'terco.json'
            ? ids(pt, 'oracoes')
            : [
                for (final i in ids(pt, 'oracoes'))
                  if (!hiddenVi.contains(i)) replacedVi[i] ?? i,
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

  test('vi/terco.json: mesmas chaves e 5 mistérios por conjunto', () {
    final pt = read('assets/conteudo/terco.json');
    final pp = read('assets/conteudo/vi/terco.json');
    expect(pp.keys.toSet(), pt.keys.toSet());
    for (final s in ['gozosos', 'luminosos', 'dolorosos', 'gloriosos']) {
      expect((pp['misterios'] as Map)[s], hasLength(5));
    }
  });

  test('vi/novenas.json: ids do pt com La Vang no lugar de Aparecida', () {
    final pt = ids(read('assets/conteudo/novenas.json'), 'novenas');
    final pj = read('assets/conteudo/vi/novenas.json');
    expect(ids(pj, 'novenas'), [for (final i in pt) replacedVi[i] ?? i]);
    for (final n in (pj['novenas'] as List)) {
      expect((n['dias'] as List).length, 9, reason: n['id'] as String);
      expect((n['abertura'] as String).trim(), isNotEmpty);
      expect((n['oracaoFinal'] as String).trim(), isNotEmpty);
    }
    final lv = (pj['novenas'] as List).firstWhere(
      (n) => n['id'] == 'duc_me_la_vang',
    );
    // A novena termina em 15/8 (Đức Mẹ Lên Trời): vai de 6 a 14 de agosto.
    expect(lv['festa'], {'mes': 8, 'dia': 15});
  });

  test('vi/santos.json: 366 chaves MMDD e nenhum texto vazio', () {
    final pt = read('assets/conteudo/santos.json');
    final pp = read('assets/conteudo/vi/santos.json');
    final mmdd = pp.keys.where((k) => !k.contains('.')).toSet();
    expect(mmdd, pt.keys.toSet());
    expect(mmdd.length, 366);
    for (final e in pp.entries) {
      expect((e.value['nome'] as String).trim(), isNotEmpty, reason: e.key);
      expect((e.value['texto'] as String).trim(), isNotEmpty, reason: e.key);
    }
    expect(pp['1124']['nome'], startsWith('Thánh Anrê Dũng Lạc'));
    expect(pp['0815']['texto'], contains('La Vang'));
  });

  test('vi: orações escondidas, La Vang no lugar de Aparecida', () {
    final o = read('assets/conteudo/vi/oracoes.json');
    final byId = {
      for (final p in (o['oracoes'] as List)) (p as Map)['id']: p['texto'],
    };
    final titulos = {
      for (final p in (o['oracoes'] as List)) (p as Map)['id']: p['titulo'],
    };
    for (final h in hiddenVi) {
      expect(byId.containsKey(h), isFalse, reason: h);
    }
    expect(titulos['duc_me_la_vang'], contains('La Vang'));
    expect(byId['duc_me_la_vang'], contains('La Vang'));
    // Nenhuma categoria fica vazia depois de esconder as orações.
    final usadas = {
      for (final p in (o['oracoes'] as List)) (p as Map)['categoria'],
    };
    for (final c in (o['categorias'] as List)) {
      expect(usadas, contains((c as Map)['id']), reason: c['id'] as String);
    }
    final todo = jsonEncode([
      o,
      read('assets/conteudo/vi/novenas.json'),
    ]).toLowerCase();
    expect(todo, isNot(contains('aparecida')));
    // Só os textos (as chaves, como offeringInviteAparecida, ficam).
    final arb = read('lib/l10n/app_vi.arb');
    final textos = jsonEncode(arb.values.toList()).toLowerCase();
    expect(textos, isNot(contains('aparecida')));
    expect(textos, isNot(contains('rosário')));
    expect(arb['offeringInviteAparecida'], contains('La Vang'));
    expect(arb['offeringInviteAparecida'], contains('Lên Trời'));
    expect(arb['creditsVoices'], contains('ElevenLabs'));
  });

  test(
    'a novena de La Vang aparece em vietnamita com o calendário do Vietnã',
    () async {
      final c = ProviderContainer(
        overrides: [
          ...await testOverrides(prefs: {kPrefCalendarCountry: 'VN'}),
          appLanguageProvider.overrideWithValue(AppLanguage.vi),
        ],
      );
      addTearDown(c.dispose);
      final novenas = await c.read(novenasProvider.future);
      expect(novenas.map((n) => n.id), contains('duc_me_la_vang'));
      expect(
        novenas.map((n) => n.id),
        isNot(contains('nossa_senhora_aparecida')),
      );
    },
  );

  test('o terço em vietnamita monta com buildRosary nos 3 tipos', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.vi),
      ],
    );
    addTearDown(c.dispose);
    final content = await c.read(rosaryContentProvider.future);
    expect(content.prayer('ave_maria').text, startsWith('Kính mừng Maria'));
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

  test('a busca sem acentos acha a Ave-Maria em vietnamita', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.vi),
      ],
    );
    addTearDown(c.dispose);
    final book = await c.read(prayerBookProvider.future);
    final achou = book.prayers.where(
      (p) => normalize('${p.title} ${p.text}').contains('kinh mung'),
    );
    expect(achou.map((p) => p.id), contains('ave_maria'));
  });

  test('normalize tira os acentos do vietnamita (compostos ou não)', () {
    expect(normalize('Kính Mừng Đức Mẹ'), 'kinh mung duc me');
    expect(
      normalize('Lạy Cha chúng con ở trên trời'),
      'lay cha chung con o tren troi',
    );
    expect(normalize('Thiên Chúa ơn phúc ưu'), 'thien chua on phuc uu');
    // A mesma frase com as marcas separadas (forma decomposta, NFD).
    expect(
      normalize('Ki\u0301nh Mu\u031b\u0300ng Đư\u031b\u0301c Me\u0323'),
      'kinh mung duc me',
    );
  });

  testWidgets('a tela do terço em vietnamita mostra "Kính mừng Maria"', (
    t,
  ) async {
    await pumpApp(
      t,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"gozosos","options":{},"index":27}',
      },
      extra: [appLanguageProvider.overrideWithValue(AppLanguage.vi)],
    );
    await t.tap(find.text('Kinh Mân Côi').last);
    await t.pumpAndSettle();
    await t.tap(find.textContaining('Tiếp tục lần hạt'));
    await t.pumpAndSettle();
    expect(find.textContaining('Kính mừng Maria'), findsWidgets);
    expect(find.byType(Scaffold), findsWidgets);
  });
}
