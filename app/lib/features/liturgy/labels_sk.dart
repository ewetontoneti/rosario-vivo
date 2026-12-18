/// Textos do calendário litúrgico em eslovaco.
///
/// TODO(sk): escrever os nomes do Tempo (domingos, semanas, festas fixas) em
/// eslovaco e implementar [LiturgyLabels] direto, sem herdar do inglês (modelo:
/// `labels_de.dart`). Enquanto isso, os textos do inglês.
library;

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'labels.dart';
import 'labels_en.dart';

class SkLabels extends EnLabels {
  /// [saintNames] vem do `santoral_names.json` da pasta de conteúdo do sk.
  const SkLabels([super.saintNames = const {}]);

  @override
  String get cacheId => 'SkLabels${saintNames.length}';
}

/// Nomes dos santos em eslovaco (id → nome), do `santoral_names.json` da pasta
/// de conteúdo do sk (`contentPath`).
final santoralNamesSkProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    contentPath('santoral_names.json', AppLanguage.sk),
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Textos do calendário com o app em sk (usado por `liturgyLabelsProvider`).
LiturgyLabels skLiturgyLabels(Ref ref) =>
    SkLabels({...?ref.watch(santoralNamesSkProvider).value});

/// Os nomes em sk ainda carregam? (`liturgicalDayProvider` espera por eles.)
bool skLabelsLoading(Ref ref) => ref.watch(santoralNamesSkProvider).isLoading;
