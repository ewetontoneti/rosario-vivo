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
CalendarRules rulesFromJson(String source) {
  final j = jsonDecode(source) as Map<String, dynamic>;
  final code = j['codigo'] as String;
  final proper = <String, SantoralEntry>{for (final r in grcRestore) r.id: r};
  for (final e in (j['propio'] as List? ?? const [])) {
    final id = e['id'] as String;
    final grade = e['grau'] as String;
    proper[id] = SantoralEntry(
      id: id,
      name: e['nombre'] as String,
      month: e['mes'] as int,
      day: e['dia'] as int,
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
  );
}

/// Regras de todos os países de língua espanhola, por código. País sem JSON
/// (ou com JSON ilegível) fica com o Calendário Romano Geral.
final rulesByCodeProvider = FutureProvider<Map<String, CalendarRules>>((
  ref,
) async {
  final load = ref.read(assetTextLoaderProvider);
  final out = <String, CalendarRules>{};
  for (final code in kSpanishCountries) {
    try {
      final text = await load('assets/conteudo/calendarios/$code.json');
      out[code] = rulesFromJson(text);
    } catch (e) {
      debugPrint('Calendário $code não carregou, usando o Romano Geral: $e');
      out[code] = romanRules;
    }
  }
  return out;
});
