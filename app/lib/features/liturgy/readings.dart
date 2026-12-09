/// Referências das leituras da missa (só a referência, nunca o texto).
library;

import 'dart:convert';

import 'calendar.dart';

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

/// Leituras do dia: a chave exata, depois sem o ciclo (".a/.b/.c");
/// null se não houver (a tela mostra só o botão da CNBB).
List<Reading>? readingsFor(
  LiturgicalDay day,
  Map<String, List<Reading>> table,
) {
  final key = day.readingsKey;
  final exact = table[key];
  if (exact != null && exact.isNotEmpty) return exact;
  final noCycle = key.replaceFirst(RegExp(r'\.[abc]$'), '');
  final r = table[noCycle];
  return (r == null || r.isEmpty) ? null : r;
}
