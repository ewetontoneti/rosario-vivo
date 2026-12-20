import 'dart:convert';
import 'dart:io';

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

/// Orações escondidas em húngaro: devoções brasileiras (`bendito`,
/// `gracas_e_louvores`) e fórmulas tradicionais sem texto húngaro conferido
/// (TRADUÇÃO NOSSA em docs/pesquisa/hu/oracoes-hu.md).
const hiddenHu = {
  'bendito',
  'gracas_e_louvores',
  'consagracao_a_nossa_senhora',
  'o_maria_concebida',
  'oferecimento_do_dia',
  'comunhao_espiritual',
  'louvores_divinos',
  'sao_miguel',
  'sao_jose',
  'jesus_manso_e_humilde',
  'oracao_do_anjo_de_fatima',
  'vinde_espirito_santo',
  'ladainha_nossa_senhora',
  'oracao_de_sao_francisco',
};

/// Em húngaro a padroeira do Brasil dá lugar à Magyarok Nagyasszonya (8/10).
const replacedHu = {'nossa_senhora_aparecida': 'magyarok_nagyasszonya'};

void main() {
  test('contentPath de hu lê a pasta hu', () {
    expect(
      contentPath('terco.json', AppLanguage.hu),
      'assets/conteudo/hu/terco.json',
    );
  });

  for (final f in ['terco.json', 'oracoes.json']) {
    test('hu/$f tem os mesmos ids do pt (menos as escondidas)', () {
      final pt = read('assets/conteudo/$f');
      final hu = read('assets/conteudo/hu/$f');
      final esperados = f == 'terco.json'
          ? ids(pt, 'oracoes')
          : [
              for (final i in ids(pt, 'oracoes'))
                if (!hiddenHu.contains(i)) replacedHu[i] ?? i,
            ];
      expect(ids(hu, 'oracoes'), esperados);
      var n = 0;
      collectStrings(hu, (s) {
        n++;
        expect(s.trim(), isNotEmpty);
      });
      expect(n, greaterThan(20));
    });
  }

  test('hu/terco.json: mesmas chaves e 5 mistérios por conjunto', () {
    final pt = read('assets/conteudo/terco.json');
    final hu = read('assets/conteudo/hu/terco.json');
    expect(hu.keys.toSet(), pt.keys.toSet());
    for (final s in ['gozosos', 'luminosos', 'dolorosos', 'gloriosos']) {
      expect((hu['misterios'] as Map)[s], hasLength(5));
    }
  });

  test('hu/novenas.json: Magyarok Nagyasszonya no lugar de Aparecida', () {
    final pt = ids(read('assets/conteudo/novenas.json'), 'novenas');
    final hj = read('assets/conteudo/hu/novenas.json');
    expect(ids(hj, 'novenas'), [for (final i in pt) replacedHu[i] ?? i]);
    for (final n in (hj['novenas'] as List)) {
      expect((n['dias'] as List).length, 9, reason: n['id'] as String);
    }
    final mn = (hj['novenas'] as List).firstWhere(
      (n) => n['id'] == 'magyarok_nagyasszonya',
    );
    expect(mn['festa'], {'mes': 10, 'dia': 8});
  });

  test('hu/santos.json: 366 chaves MMDD, HU.* do calendário e nada vazio', () {
    final pt = read('assets/conteudo/santos.json');
    final hu = read('assets/conteudo/hu/santos.json');
    final mmdd = hu.keys.where((k) => !k.contains('.')).toSet();
    expect(mmdd, pt.keys.toSet());
    expect(mmdd.length, 366);
    for (final e in hu.entries) {
      expect((e.value['nome'] as String).trim(), isNotEmpty, reason: e.key);
      expect((e.value['texto'] as String).trim(), isNotEmpty, reason: e.key);
    }
    final proper =
        read('assets/conteudo/calendarios/HU.json')['propio'] as List;
    for (final p in proper) {
      if (p['grau'] == 'facultativa') continue;
      expect(hu['HU.${p['id']}'], isNotNull, reason: p['id'] as String);
    }
    expect(jsonEncode(hu).toLowerCase(), isNot(contains('aparecida')));
  });

  test('hu: orações escondidas e nenhuma categoria vazia', () {
    final o = read('assets/conteudo/hu/oracoes.json');
    final byId = {for (final p in (o['oracoes'] as List)) (p as Map)['id']: p};
    for (final h in hiddenHu) {
      expect(byId.containsKey(h), isFalse, reason: h);
    }
    expect(
      byId['magyarok_nagyasszonya']!['titulo'],
      contains('Magyarok Nagyasszony'),
    );
    final usadas = {for (final p in byId.values) p['categoria']};
    for (final c in (o['categorias'] as List)) {
      expect(usadas, contains((c as Map)['id']), reason: c['id'] as String);
    }
    final todo = jsonEncode([
      o,
      read('assets/conteudo/hu/novenas.json'),
      read('assets/conteudo/hu/terco.json'),
    ]).toLowerCase();
    expect(todo, isNot(contains('aparecida')));
    final arb = read('lib/l10n/app_hu.arb');
    final textos = jsonEncode(arb.values.toList()).toLowerCase();
    expect(textos, isNot(contains('aparecida')));
    expect(arb['offeringInviteAparecida'], contains('Magyarok Nagyasszonya'));
    expect(arb['creditsVoices'], contains('ElevenLabs'));
  });

  test('o terço em húngaro monta com buildRosary nos 3 tipos', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.hu),
      ],
    );
    addTearDown(c.dispose);
    final content = await c.read(rosaryContentProvider.future);
    expect(
      content.prayer('ave_maria').text,
      startsWith('Üdvözlégy, Mária, kegyelemmel teljes'),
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

  test('a busca por "udvozlegy" acha a Ave-Maria em húngaro', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.hu),
      ],
    );
    addTearDown(c.dispose);
    final book = await c.read(prayerBookProvider.future);
    final achou = book.prayers.where(
      (p) => normalize('${p.title} ${p.text}').contains('udvozlegy'),
    );
    expect(achou.map((p) => p.id), contains('ave_maria'));
    expect(normalize('Üdvözlégy Őrangyal Szűz'), 'udvozlegy orangyal szuz');
  });

  test('a novena da Magyarok Nagyasszonya aparece em húngaro', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(prefs: {kPrefCalendarCountry: 'HU'}),
        appLanguageProvider.overrideWithValue(AppLanguage.hu),
      ],
    );
    addTearDown(c.dispose);
    final novenas = await c.read(novenasProvider.future);
    expect(novenas.map((n) => n.id), contains('magyarok_nagyasszonya'));
    expect(
      novenas.map((n) => n.id),
      isNot(contains('nossa_senhora_aparecida')),
    );
  });
}
