import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';

enum MysterySet { gozosos, luminosos, dolorosos, gloriosos }

class Prayer {
  const Prayer({required this.id, required this.title, required this.text});
  final String id;
  final String title;
  final String text;
}

class Mystery {
  const Mystery({
    required this.set,
    required this.number,
    required this.title,
    required this.reference,
  });
  final MysterySet set;
  final int number;
  final String title;
  final String reference;
}

/// Textos do terço (assets/conteudo/terco.json).
class RosaryContent {
  RosaryContent._(this._prayers, this._mysteries, this._titles);

  factory RosaryContent.fromJson(Map<String, dynamic> j) {
    final prayers = {
      for (final p in (j['oracoes'] as List).cast<Map<String, dynamic>>())
        p['id'] as String: Prayer(
          id: p['id'] as String,
          title: p['titulo'] as String,
          text: p['texto'] as String,
        ),
    };
    final ms = j['misterios'] as Map<String, dynamic>;
    final mysteries = {
      for (final s in MysterySet.values)
        s: [
          for (final (i, m)
              in (ms[s.name] as List).cast<Map<String, dynamic>>().indexed)
            Mystery(
              set: s,
              number: i + 1,
              title: m['titulo'] as String,
              reference: m['referencia'] as String,
            ),
        ],
    };
    final titles = {
      for (final s in MysterySet.values)
        s: (j['titulos'] as Map<String, dynamic>)[s.name] as String,
    };
    return RosaryContent._(prayers, mysteries, titles);
  }

  final Map<String, Prayer> _prayers;
  final Map<MysterySet, List<Mystery>> _mysteries;
  final Map<MysterySet, String> _titles;

  Prayer prayer(String id) =>
      _prayers[id] ?? (throw ArgumentError.value(id, 'id', 'oração'));

  List<Mystery> mysteries(MysterySet s) => _mysteries[s]!;

  String setTitle(MysterySet s) => _titles[s]!;
}

final rosaryContentProvider = FutureProvider<RosaryContent>((ref) async {
  final text = await ref.read(assetTextLoaderProvider)(
    contentPath('terco.json', ref.watch(appLanguageProvider)),
  );
  return RosaryContent.fromJson(jsonDecode(text) as Map<String, dynamic>);
});
