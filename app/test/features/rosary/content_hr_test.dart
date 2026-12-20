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

/// Orações escondidas em croata (lista e motivo em
/// docs/pesquisa/hr/oracoes-hr.md): o `bendito` (devoção brasileira) e as
/// fórmulas tradicionais fixas cujo texto croata estabelecido não pudemos
/// conferir numa fonte.
const hiddenHr = {
  'bendito',
  'consagracao_a_nossa_senhora',
  'oferecimento_do_dia',
  'comunhao_espiritual',
  'gracas_e_louvores',
  'louvores_divinos',
  'sao_miguel',
  'sao_jose',
  'te_deum',
};

/// Em croata a padroeira do Brasil dá lugar à Majka Božja Bistrička.
const replacedHr = {'nossa_senhora_aparecida': 'majka_bozja_bistricka'};

void main() {
  test('contentPath de hr lê a pasta hr', () {
    expect(
      contentPath('terco.json', AppLanguage.hr),
      'assets/conteudo/hr/terco.json',
    );
  });

  for (final f in ['terco.json', 'oracoes.json']) {
    test(
      'hr/$f tem os mesmos ids do pt (menos as escondidas) e nada vazio',
      () {
        final pt = read('assets/conteudo/$f');
        final hr = read('assets/conteudo/hr/$f');
        final esperados = f == 'terco.json'
            ? ids(pt, 'oracoes')
            : [
                for (final i in ids(pt, 'oracoes'))
                  if (!hiddenHr.contains(i)) replacedHr[i] ?? i,
              ];
        expect(ids(hr, 'oracoes'), esperados);
        var n = 0;
        collectStrings(hr, (s) {
          n++;
          expect(s.trim(), isNotEmpty);
        });
        expect(n, greaterThan(20));
      },
    );
  }

  test('hr/terco.json: mesmas chaves e 5 mistérios por conjunto', () {
    final pt = read('assets/conteudo/terco.json');
    final hr = read('assets/conteudo/hr/terco.json');
    expect(hr.keys.toSet(), pt.keys.toSet());
    for (final s in ['gozosos', 'luminosos', 'dolorosos', 'gloriosos']) {
      expect((hr['misterios'] as Map)[s], hasLength(5));
    }
  });

  test('hr/novenas.json: ids do pt com Bistrica no lugar de Aparecida', () {
    final pt = ids(read('assets/conteudo/novenas.json'), 'novenas');
    final hj = read('assets/conteudo/hr/novenas.json');
    expect(ids(hj, 'novenas'), [for (final i in pt) replacedHr[i] ?? i]);
    for (final n in (hj['novenas'] as List)) {
      expect((n['dias'] as List).length, 9, reason: n['id'] as String);
      expect((n['abertura'] as String).trim(), isNotEmpty);
      expect((n['oracaoFinal'] as String).trim(), isNotEmpty);
    }
    final b = (hj['novenas'] as List).firstWhere(
      (n) => n['id'] == 'majka_bozja_bistricka',
    );
    // A novena termina na véspera de 13/7 (Blažena Djevica Marija Bistrička).
    expect(b['festa'], {'mes': 7, 'dia': 13});
  });

  test('hr/santos.json: 366 chaves MMDD, próprios de HR e BA, nada vazio', () {
    final pt = read('assets/conteudo/santos.json');
    final hr = read('assets/conteudo/hr/santos.json');
    final mmdd = hr.keys.where((k) => !k.contains('.')).toSet();
    expect(mmdd, pt.keys.toSet());
    expect(mmdd.length, 366);
    for (final e in hr.entries) {
      expect((e.value['nome'] as String).trim(), isNotEmpty, reason: e.key);
      final t = (e.value['texto'] as String).trim();
      expect(t, isNotEmpty, reason: e.key);
      expect(t.length, greaterThan(200), reason: e.key);
    }
    // Todo próprio não facultativo de HR e BA tem o texto do país.
    for (final code in ['HR', 'BA']) {
      final propio =
          read('assets/conteudo/calendarios/$code.json')['propio'] as List;
      for (final p in propio) {
        if (p['grau'] == 'facultativa') continue;
        final mmdd =
            '${(p['mes'] as int).toString().padLeft(2, '0')}'
            '${(p['dia'] as int).toString().padLeft(2, '0')}';
        expect(
          hr.containsKey('$code.${p['id']}') || hr.containsKey(mmdd),
          isTrue,
          reason: '$code ${p['id']}',
        );
      }
      expect(hr.containsKey('$code.aloysius_stepinac_bishop_martyr'), isTrue);
    }
  });

  test('hr: orações escondidas, Bistrica no lugar de Aparecida', () {
    final o = read('assets/conteudo/hr/oracoes.json');
    final byId = {
      for (final p in (o['oracoes'] as List)) (p as Map)['id']: p['texto'],
    };
    final titulos = {
      for (final p in (o['oracoes'] as List)) (p as Map)['id']: p['titulo'],
    };
    for (final h in hiddenHr) {
      expect(byId.containsKey(h), isFalse, reason: h);
    }
    expect(titulos['majka_bozja_bistricka'], contains('Bistričk'));
    final usadas = {
      for (final p in (o['oracoes'] as List)) (p as Map)['categoria'],
    };
    for (final c in (o['categorias'] as List)) {
      expect(usadas, contains((c as Map)['id']), reason: c['id'] as String);
    }
    final todo = jsonEncode([
      o,
      read('assets/conteudo/hr/novenas.json'),
      read('assets/conteudo/hr/terco.json'),
    ]).toLowerCase();
    expect(todo, isNot(contains('aparecida')));
    final arb = read('lib/l10n/app_hr.arb');
    final textos = jsonEncode(arb.values.toList()).toLowerCase();
    expect(textos, isNot(contains('aparecida')));
    expect(arb['offeringInviteAparecida'], contains('Bistričk'));
    expect(arb['creditsVoices'], contains('ElevenLabs'));
  });

  test('a novena de Bistrica aparece em croata com o calendário HR', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(prefs: {kPrefCalendarCountry: 'HR'}),
        appLanguageProvider.overrideWithValue(AppLanguage.hr),
      ],
    );
    addTearDown(c.dispose);
    final novenas = await c.read(novenasProvider.future);
    expect(novenas.map((n) => n.id), contains('majka_bozja_bistricka'));
    expect(
      novenas.map((n) => n.id),
      isNot(contains('nossa_senhora_aparecida')),
    );
  });

  test('o terço em croata monta com buildRosary nos 3 tipos', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.hr),
      ],
    );
    addTearDown(c.dispose);
    final content = await c.read(rosaryContentProvider.future);
    expect(content.prayer('ave_maria').text, startsWith('Zdravo Marijo'));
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

  test('a busca sem acentos acha orações em croata', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.hr),
      ],
    );
    addTearDown(c.dispose);
    final book = await c.read(prayerBookProvider.future);
    List<String> find(String q) => [
      for (final p in book.prayers)
        if (normalize('${p.title} ${p.text}').contains(q)) p.id,
    ];
    expect(find('anđeo'.replaceAll('đ', 'd')), contains('angelus'));
    expect(find('bozja bistricka'), contains('majka_bozja_bistricka'));
    expect(find('dusa'), isNotEmpty);
    expect(normalize('Čćšžđ ČĆŠŽĐ'), 'ccszd ccszd');
  });

  testWidgets('a tela do terço em croata mostra "Zdravo Marijo"', (t) async {
    await pumpApp(
      t,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"gozosos","options":{},"index":27}',
      },
      extra: [appLanguageProvider.overrideWithValue(AppLanguage.hr)],
    );
    await t.tap(find.text('Krunica').last);
    await t.pumpAndSettle();
    await t.tap(find.textContaining('Nastavi krunicu'));
    await t.pumpAndSettle();
    expect(find.textContaining('Zdravo Marijo'), findsWidgets);
    expect(find.byType(Scaffold), findsWidgets);
  });
}
