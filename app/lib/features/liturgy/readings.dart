/// Referências das leituras da missa (só a referência, nunca o texto).
library;

import 'dart:convert';

import '../../core/locale_choice.dart';
import 'calendar.dart';
import 'refs_de.dart';
import 'refs_en.dart';
import 'refs_es.dart';
import 'refs_fr.dart';
import 'refs_hr.dart';
import 'refs_hu.dart';
import 'refs_id.dart';
import 'refs_it.dart';
import 'refs_ko.dart';
import 'refs_lt.dart';
import 'refs_nl.dart';
import 'refs_pl.dart';
import 'refs_pt_pt.dart';
import 'refs_sk.dart';
import 'refs_vi.dart';

/// A referência como o idioma do app a mostra (em português, a da CNBB).
String readingRefFor(AppLanguage language, String ref) => switch (language) {
  AppLanguage.pt => ref,
  AppLanguage.ptPT => refPtPt(ref),
  AppLanguage.es => refEs(ref),
  AppLanguage.en => refEn(ref),
  AppLanguage.fr => refFr(ref),
  AppLanguage.it => refIt(ref),
  AppLanguage.pl => refPl(ref),
  AppLanguage.de => refDe(ref),
  // Plano 13: cada idioma novo tem as siglas em refs_<código>.dart.
  AppLanguage.id => refId(ref),
  AppLanguage.vi => refVi(ref),
  AppLanguage.ko => refKo(ref),
  AppLanguage.hu => refHu(ref),
  AppLanguage.nl => refNl(ref),
  AppLanguage.hr => refHr(ref),
  AppLanguage.sk => refSk(ref),
  AppLanguage.lt => refLt(ref),
};

enum ReadingKind { first, psalm, second, gospel }

class Reading {
  const Reading({required this.kind, required this.ref, this.shortRef});

  final ReadingKind kind;

  /// Ex.: "Lc 1,26-38" (na forma longa, quando há duas).
  final String ref;

  /// Forma breve, quando o Lecionário oferece.
  final String? shortRef;
}

ReadingKind? _kind(String tipo) => switch (tipo) {
  '1a' => ReadingKind.first,
  'salmo' => ReadingKind.psalm,
  '2a' => ReadingKind.second,
  'evangelho' => ReadingKind.gospel,
  _ => null,
};

/// Lê o `leituras.json`: `{ chave: { "titulo", "leituras": [...] } }`.
Map<String, List<Reading>> parseReadings(String source) {
  final raw = jsonDecode(source) as Map<String, dynamic>;
  return {
    for (final e in raw.entries)
      e.key: [
        for (final l in (e.value['leituras'] as List))
          if (_kind(l['tipo'] as String) case final k?)
            Reading(
              kind: k,
              ref: l['ref'] as String,
              shortRef: l['refBreve'] as String?,
            ),
      ],
  };
}

/// Leituras do dia, nesta ordem:
/// - no domingo, a forma de domingo da festa ("0914.1", com a 2ª leitura);
/// - a chave exata; a chave sem o ciclo (".a/.b/.c");
/// - as leituras do dia de semana (memória sem leituras próprias).
/// null se nada houver (a tela mostra só o botão da CNBB).
List<Reading>? readingsFor(
  LiturgicalDay day,
  Map<String, List<Reading>> table,
) => switch (readingsKeyFor(day, table)) {
  final k? => table[k],
  null => null,
};

/// A chave da tabela que [readingsFor] usa no dia (null se nenhuma).
String? readingsKeyFor(LiturgicalDay day, Map<String, List<Reading>> table) {
  final key = day.readingsKey;
  String noCycle(String k) => k.replaceFirst(RegExp(r'\.[abc]$'), '');
  final tries = [
    if (day.time.weekday == 1) '$key.1',
    key,
    noCycle(key),
    if (day.fallbackKey case final f?) ...[f, noCycle(f)],
  ];
  for (final k in tries) {
    final r = table[k];
    if (r != null && r.isNotEmpty) return k;
  }
  return null;
}
