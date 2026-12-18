/// Textos do calendário litúrgico em lituano.
///
/// TODO(lt): escrever os nomes do Tempo (domingos, semanas, festas fixas) em
/// lituano e implementar [LiturgyLabels] direto, sem herdar do inglês (modelo:
/// `labels_de.dart`). Enquanto isso, os textos do inglês.
library;

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'labels.dart';
import 'labels_en.dart';

class LtLabels extends EnLabels {
  /// [saintNames] vem do `santoral_names.json` da pasta de conteúdo do lt.
  const LtLabels([super.saintNames = const {}]);

  @override
  String get cacheId => 'LtLabels${saintNames.length}';
}

/// Nomes dos santos em lituano (id → nome), do `santoral_names.json` da pasta
/// de conteúdo do lt (`contentPath`).
final santoralNamesLtProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    contentPath('santoral_names.json', AppLanguage.lt),
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Textos do calendário com o app em lt (usado por `liturgyLabelsProvider`).
LiturgyLabels ltLiturgyLabels(Ref ref) =>
    LtLabels({...?ref.watch(santoralNamesLtProvider).value});

/// Os nomes em lt ainda carregam? (`liturgicalDayProvider` espera por eles.)
bool ltLabelsLoading(Ref ref) => ref.watch(santoralNamesLtProvider).isLoading;
