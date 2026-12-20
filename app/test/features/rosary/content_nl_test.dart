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

/// Orações escondidas em holandês: devoções brasileiras (`bendito`,
/// `gracas_e_louvores`) e fórmulas sem texto holandês estabelecido e
/// conferido em fonte (ver docs/pesquisa/nl/oracoes-nl.md).
const hiddenNl = {
  'consagracao_a_nossa_senhora',
  'o_maria_concebida',
  'oferecimento_do_dia',
  'comunhao_espiritual',
  'gracas_e_louvores',
  'sao_miguel',
  'sao_jose',
  'bendito',
  'louvores_divinos',
  'jesus_manso_e_humilde',
};

/// Em holandês a padroeira do Brasil dá lugar a Onze Lieve Vrouw ter Nood
/// (Heiloo), com a novena até 15/8.
const replacedNl = {'nossa_senhora_aparecida': 'nossa_senhora_ter_nood'};

void main() {
  test('contentPath de nl lê a pasta nl', () {
    expect(
      contentPath('terco.json', AppLanguage.nl),
      'assets/conteudo/nl/terco.json',
    );
  });

  for (final f in ['terco.json', 'oracoes.json']) {
    test('nl/$f tem os mesmos ids do pt (menos as escondidas)', () {
      final pt = read('assets/conteudo/$f');
      final nl = read('assets/conteudo/nl/$f');
      final esperados = f == 'terco.json'
          ? ids(pt, 'oracoes')
          : [
              for (final i in ids(pt, 'oracoes'))
                if (!hiddenNl.contains(i)) replacedNl[i] ?? i,
            ];
      expect(ids(nl, 'oracoes'), esperados);
      var n = 0;
      collectStrings(nl, (s) {
        n++;
        expect(s.trim(), isNotEmpty);
      });
      expect(n, greaterThan(20));
    });
  }

  test('nl/terco.json: mesmas chaves e 5 mistérios por conjunto', () {
    final pt = read('assets/conteudo/terco.json');
    final nl = read('assets/conteudo/nl/terco.json');
    expect(nl.keys.toSet(), pt.keys.toSet());
    for (final s in ['gozosos', 'luminosos', 'dolorosos', 'gloriosos']) {
      expect((nl['misterios'] as Map)[s], hasLength(5));
    }
  });

  test('nl/novenas.json: ter Nood no lugar de Aparecida', () {
    final pt = ids(read('assets/conteudo/novenas.json'), 'novenas');
    final hj = read('assets/conteudo/nl/novenas.json');
    expect(ids(hj, 'novenas'), [for (final i in pt) replacedNl[i] ?? i]);
    for (final n in (hj['novenas'] as List)) {
      expect((n['dias'] as List).length, 9, reason: n['id'] as String);
    }
    final mn = (hj['novenas'] as List).firstWhere(
      (n) => n['id'] == 'nossa_senhora_ter_nood',
    );
    expect(mn['festa'], {'mes': 8, 'dia': 15});
  });

  test('nl/santos.json: 366 chaves MMDD, NL.* e BE.* e nada vazio', () {
    final pt = read('assets/conteudo/santos.json');
    final nl = read('assets/conteudo/nl/santos.json');
    final mmdd = nl.keys.where((k) => !k.contains('.')).toSet();
    expect(mmdd, pt.keys.toSet());
    expect(mmdd.length, 366);
    for (final e in nl.entries) {
      expect((e.value['nome'] as String).trim(), isNotEmpty, reason: e.key);
      expect((e.value['texto'] as String).trim(), isNotEmpty, reason: e.key);
    }
    // Próprio que não existe no calendário geral (ou muda de grau) tem
    // cartão com a chave do país.
    for (final id in [
      'NL.peter_chanel_priest',
      'NL.our_lord_jesus_christ_the_eternal_high_priest',
      'NL.lidwina_of_schiedam_virgin',
      'NL.martyrs_of_gorkum',
      'NL.titus_brandsma_priest_martyr',
      'NL.holy_preachers_of_the_faith_in_our_regions',
      'BE.amand_of_maastricht_bishop',
      'BE.damien_de_veuster_priest',
      'BE.hubert_of_liege_bishop',
    ]) {
      expect(nl[id], isNotNull, reason: id);
    }
    expect(jsonEncode(nl).toLowerCase(), isNot(contains('aparecida')));
  });

  test('nl: orações escondidas e nenhuma categoria vazia', () {
    final o = read('assets/conteudo/nl/oracoes.json');
    final byId = {for (final p in (o['oracoes'] as List)) (p as Map)['id']: p};
    for (final h in hiddenNl) {
      expect(byId.containsKey(h), isFalse, reason: h);
    }
    expect(byId['nossa_senhora_ter_nood']!['titulo'], contains('ter Nood'));
    final usadas = {for (final p in byId.values) p['categoria']};
    for (final c in (o['categorias'] as List)) {
      expect(usadas, contains((c as Map)['id']), reason: c['id'] as String);
    }
    final todo = jsonEncode([
      o,
      read('assets/conteudo/nl/novenas.json'),
      read('assets/conteudo/nl/terco.json'),
    ]).toLowerCase();
    expect(todo, isNot(contains('aparecida')));
    final arb = read('lib/l10n/app_nl.arb');
    final textos = jsonEncode(arb.values.toList()).toLowerCase();
    expect(textos, isNot(contains('aparecida')));
    expect(arb['offeringInviteAparecida'], contains('ter Nood'));
    expect(arb['creditsVoices'], contains('ElevenLabs'));
  });

  test('o terço em holandês monta com buildRosary nos 3 tipos', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.nl),
      ],
    );
    addTearDown(c.dispose);
    final content = await c.read(rosaryContentProvider.future);
    expect(
      content.prayer('ave_maria').text,
      startsWith('Wees gegroet, Maria, vol van genade'),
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

  test('a busca por "geloofsbelijdenis" e "Michael" com trema', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(),
        appLanguageProvider.overrideWithValue(AppLanguage.nl),
      ],
    );
    addTearDown(c.dispose);
    final book = await c.read(prayerBookProvider.future);
    final achou = book.prayers.where(
      (p) => normalize('${p.title} ${p.text}').contains('geloofsbelijdenis'),
    );
    expect(achou.map((p) => p.id), contains('creio'));
    expect(normalize('Michaël Thaddeüs Israël'), 'michael thaddeus israel');
  });

  test('a novena de ter Nood aparece em holandês', () async {
    final c = ProviderContainer(
      overrides: [
        ...await testOverrides(prefs: {kPrefCalendarCountry: 'NL'}),
        appLanguageProvider.overrideWithValue(AppLanguage.nl),
      ],
    );
    addTearDown(c.dispose);
    final novenas = await c.read(novenasProvider.future);
    expect(novenas.map((n) => n.id), contains('nossa_senhora_ter_nood'));
    expect(
      novenas.map((n) => n.id),
      isNot(contains('nossa_senhora_aparecida')),
    );
  });
}
