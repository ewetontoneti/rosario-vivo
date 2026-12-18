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

/// Orações tradicionais de fórmula fixa sem texto alemão estabelecido
/// (status TRADUÇÃO NOSSA em docs/pesquisa/de/oracoes-de.md), escondidas em
/// alemão, mais o `bendito` (devoção brasileira).
const hiddenDe = {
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
};

/// Em alemão a padroeira do Brasil dá lugar à Muttergottes von Altötting.
const replacedDe = {'nossa_senhora_aparecida': 'nossa_senhora_de_altoetting'};

void main() {
  test('contentPath de de lê a pasta de', () {
    expect(
      contentPath('terco.json', AppLanguage.de),
      'assets/conteudo/de/terco.json',
    );
  });

  for (final f in ['terco.json', 'oracoes.json']) {
    test(
      'de/$f tem os mesmos ids do pt (menos as escondidas) e nada vazio',
      () {
        final pt = read('assets/conteudo/$f');
        final pp = read('assets/conteudo/de/$f');
        final esperados = f == 'terco.json'
            ? ids(pt, 'oracoes')
            : [
                for (final i in ids(pt, 'oracoes'))
                  if (!hiddenDe.contains(i)) replacedDe[i] ?? i,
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

  test('de/terco.json: mesmas chaves e 5 mistérios por conjunto', () {
    final pt = read('assets/conteudo/terco.json');
    final pp = read('assets/conteudo/de/terco.json');
    expect(pp.keys.toSet(), pt.keys.toSet());
    for (final s in ['gozosos', 'luminosos', 'dolorosos', 'gloriosos']) {
      expect((pp['misterios'] as Map)[s], hasLength(5));
    }
  });

  test('de/novenas.json: ids do pt com Częstochowa no lugar de Aparecida', () {
    final pt = ids(read('assets/conteudo/novenas.json'), 'novenas');
    final pj = read('assets/conteudo/de/novenas.json');
    expect(ids(pj, 'novenas'), [for (final i in pt) replacedDe[i] ?? i]);
    for (final n in (pj['novenas'] as List)) {
      expect((n['dias'] as List).length, 9, reason: n['id'] as String);
      expect((n['abertura'] as String).trim(), isNotEmpty);
      expect((n['oracaoFinal'] as String).trim(), isNotEmpty);
    }
    final alt = (pj['novenas'] as List).firstWhere(
      (n) => n['id'] == 'nossa_senhora_de_altoetting',
    );
    // A novena termina em 15/8 (Mariä Himmelfahrt): vai de 6 a 14 de agosto.
    expect(alt['festa'], {'mes': 8, 'dia': 15});
  });

  test('de/santos.json: 366 chaves MMDD e nenhum texto vazio', () {
    final pt = read('assets/conteudo/santos.json');
    final pp = read('assets/conteudo/de/santos.json');
    final mmdd = pp.keys.where((k) => !k.contains('.')).toSet();
    expect(mmdd, pt.keys.toSet());
    expect(mmdd.length, 366);
    for (final e in pp.entries) {
      expect((e.value['nome'] as String).trim(), isNotEmpty, reason: e.key);
      expect((e.value['texto'] as String).trim(), isNotEmpty, reason: e.key);
    }
  });

  test('de: orações escondidas, Altötting no lugar de Aparecida', () {
    final o = read('assets/conteudo/de/oracoes.json');
    final byId = {
      for (final p in (o['oracoes'] as List)) (p as Map)['id']: p['texto'],
    };
    final titulos = {
      for (final p in (o['oracoes'] as List)) (p as Map)['id']: p['titulo'],
    };
    for (final h in hiddenDe) {
      expect(byId.containsKey(h), isFalse, reason: h);
    }
    expect(titulos['nossa_senhora_de_altoetting'], contains('Altötting'));
    expect(byId['nossa_senhora_de_altoetting'], contains('Mutter der Gnaden'));
    // Nenhuma categoria fica vazia depois de esconder as orações.
    final usadas = {
      for (final p in (o['oracoes'] as List)) (p as Map)['categoria'],
    };
    for (final c in (o['categorias'] as List)) {
      expect(usadas, contains((c as Map)['id']), reason: c['id'] as String);
    }
    final todo = jsonEncode([
      o,
      read('assets/conteudo/de/novenas.json'),
    ]).toLowerCase();
    expect(todo, isNot(contains('aparecida')));
    // Só os textos (as chaves, como offeringInviteAparecida, ficam).
    final arb = read('lib/l10n/app_de.arb');
    final textos = jsonEncode(arb.values.toList()).toLowerCase();
    expect(textos, isNot(contains('aparecida')));
    expect(arb['offeringInviteAparecida'], contains('Altötting'));
    expect(arb['offeringInviteAparecida'], contains('Himmelfahrt'));
    expect(arb['creditsVoices'], contains('ElevenLabs'));
  });

  test(
    'a novena de Altötting aparece em alemão com o calendário da Alemanha',
    () async {
      final c = ProviderContainer(
        overrides: [
          ...await testOverrides(prefs: {kPrefCalendarCountry: 'DE'}),
          appLanguageProvider.overrideWithValue(AppLanguage.de),
        ],
      );
      addTearDown(c.dispose);
      final novenas = await c.read(novenasProvider.future);
      expect(novenas.map((n) => n.id), contains('nossa_senhora_de_altoetting'));
      expect(
        novenas.map((n) => n.id),
        isNot(contains('nossa_senhora_aparecida')),
      );
    },
  );

  test('o terço em alemão monta com buildRosary nos 3 tipos', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.de),
      ],
    );
    addTearDown(c.dispose);
    final content = await c.read(rosaryContentProvider.future);
    expect(
      content.prayer('ave_maria').text,
      startsWith('Gegrüßet seist du, Maria'),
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

  test('a busca por "gruss" acha a Ave-Maria em alemão', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.de),
      ],
    );
    addTearDown(c.dispose);
    final book = await c.read(prayerBookProvider.future);
    final achou = book.prayers.where(
      (p) => normalize('${p.title} ${p.text}').contains('gruss'),
    );
    expect(achou.map((p) => p.id), contains('ave_maria'));
    expect(normalize('Gegrüßet Größe Äpfel Öl'), 'gegrusset grosse apfel ol');
  });

  testWidgets('a tela do terço em alemão mostra "Gegrüßet seist du, Maria"', (
    t,
  ) async {
    await pumpApp(
      t,
      prefs: {
        'terco.sessao':
            '{"kind":"terco","set":"gozosos","options":{},"index":27}',
      },
      extra: [appLanguageProvider.overrideWithValue(AppLanguage.de)],
    );
    await t.tap(find.text('Rosenkranz').last);
    await t.pumpAndSettle();
    await t.tap(find.textContaining('Rosenkranz fortsetzen'));
    await t.pumpAndSettle();
    expect(find.textContaining('Gegrüßet seist du, Maria'), findsWidgets);
    expect(find.byType(Scaffold), findsWidgets);
  });
}
