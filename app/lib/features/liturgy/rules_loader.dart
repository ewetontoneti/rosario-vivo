/// Regras do calendário de cada país, lidas de
/// `assets/conteudo/calendarios/<pais>.json`.
///
/// Formato do JSON:
/// - `codigo`: 'MX', 'CO'...;
/// - `epifania`: 'domingo' (domingo de 2 a 8/1) ou '6ene';
/// - `ascension_domingo`, `corpus_domingo`: true se passam para o domingo;
/// - `al_domingo`: ids do santoral levados ao domingo;
/// - `inmaculada_domingo_adviento`, `todos_santos_sabado`: como no Brasil;
/// - `propio`: lista no formato do `santoral.json` (com `nombre` em espanhol)
///   que soma ou substitui (pelo id) o Calendário Romano Geral; `clave`
///   opcional diz de que data/chave vêm as leituras próprias;
/// - festa móvel: em vez de `mes`/`dia`, `pascua` = dias depois da Páscoa;
/// - `quitar`: ids do Geral que o país não celebra.
///
/// Todo país parte do Calendário Romano Geral: sem o próprio do Brasil
/// ([brazilOnlyIds]) e com o Geral devolvido ao lugar ([grcRestore]).
library;

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'calendar.dart';

LitColor _colorOf(String c) => switch (c) {
  'red' => LitColor.red,
  'purple' || 'black' => LitColor.purple,
  'rose' => LitColor.rose,
  'green' => LitColor.green,
  _ => LitColor.white,
};

/// Lê o JSON de um país e devolve as regras dele.
///
/// [extraProper] soma entradas ao `propio` (no formato do JSON): os EUA em
/// inglês ganham as 2 memórias que o `US.json` em espanhol não tem, e a Suíça
/// em italiano ganha o próprio de Lugano ([variant] 'it').
CalendarRules rulesFromJson(
  String source, {
  List<dynamic> extraProper = const [],
  String? variant,
}) {
  final j = jsonDecode(source) as Map<String, dynamic>;
  final code = j['codigo'] as String;
  final proper = <String, SantoralEntry>{for (final r in grcRestore) r.id: r};
  for (final e in [...(j['propio'] as List? ?? const []), ...extraProper]) {
    final id = e['id'] as String;
    assert(
      e['pascua'] != null || (e['mes'] != null && e['dia'] != null),
      '$code.$id: precisa de mes/dia ou pascua',
    );
    final grade = e['grau'] as String;
    proper[id] = SantoralEntry(
      id: id,
      name: e['nombre'] as String,
      month: e['mes'] as int? ?? 0,
      day: e['dia'] as int? ?? 0,
      easterOffset: e['pascua'] as int?,
      grade: grade,
      color: _colorOf(e['cor'] as String),
      readingKey:
          e['clave'] as String? ??
          (grade == 'facultativa' ? null : '$code.$id'),
    );
  }
  return CalendarRules(
    code: code,
    epiphany: (j['epifania'] as String) == 'domingo'
        ? EpiphanyRule.sundayJan2to8
        : EpiphanyRule.jan6,
    ascensionOnSunday: j['ascension_domingo'] as bool,
    corpusOnSunday: j['corpus_domingo'] as bool,
    toSunday: {...?(j['al_domingo'] as List?)?.cast<String>()},
    immaculateKeepsAdventSunday:
        j['inmaculada_domingo_adviento'] as bool? ?? false,
    allSaintsSaturdayWhenNov2Sunday: j['todos_santos_sabado'] as bool? ?? false,
    proper: proper.values.toList(),
    removed: {...brazilOnlyIds, ...?(j['quitar'] as List?)?.cast<String>()},
    variant: variant,
  );
}

/// Regras de todos os países de língua espanhola, inglesa, portuguesa,
/// francesa, italiana, polonesa e alemã (fora o Brasil) e dos 8 idiomas do
/// plano 13, por código. País
/// sem JSON (ou com JSON ilegível) fica com o Calendário Romano Geral. Com o
/// app em inglês, os EUA somam `US.en.missing_propio.json`; com o app em
/// italiano, a Suíça soma o `propio` de `CH.it.names.json` (diocese de Lugano),
/// que o francês da Suíça não tem.
final rulesByCodeProvider = FutureProvider<Map<String, CalendarRules>>((
  ref,
) async {
  final load = ref.read(assetTextLoaderProvider);
  final language = ref.watch(appLanguageProvider);
  final english = language == AppLanguage.en;
  final italian = language == AppLanguage.it;
  final out = <String, CalendarRules>{};
  for (final code in {
    ...kSpanishCountries,
    ...kEnglishCountries,
    ...kPortugueseCountries,
    ...kFrenchCountries,
    ...kItalianCountries,
    ...kPolishCountries,
    ...kGermanCountries,
    // Plano 13: os países dos 8 idiomas novos (idiomas/idioma_<código>.dart).
    ...kNewLanguageCountries,
  }) {
    try {
      final text = await load('assets/conteudo/calendarios/$code.json');
      var extra = <dynamic>[];
      if (english && code == 'US') {
        try {
          extra =
              jsonDecode(
                    await load(
                      'assets/conteudo/calendarios/US.en.missing_propio.json',
                    ),
                  )
                  as List;
        } catch (e) {
          debugPrint('Memórias extras dos EUA não carregaram: $e');
        }
      }
      String? variant;
      if (italian && code == 'CH') {
        try {
          final it =
              jsonDecode(
                    await load('assets/conteudo/calendarios/CH.it.names.json'),
                  )
                  as Map<String, dynamic>;
          extra = it['propio'] as List;
          variant = 'it';
        } catch (e) {
          debugPrint('Próprio de Lugano não carregou: $e');
        }
      }
      out[code] = rulesFromJson(text, extraProper: extra, variant: variant);
    } catch (e) {
      debugPrint('Calendário $code não carregou, usando o Romano Geral: $e');
      out[code] = romanRules;
    }
  }
  return out;
});
