/// Textos do calendário litúrgico em coreano.
///
/// TODO(ko): escrever os nomes do Tempo (domingos, semanas, festas fixas) em
/// coreano e implementar [LiturgyLabels] direto, sem herdar do inglês (modelo:
/// `labels_de.dart`). Enquanto isso, os textos do inglês.
library;

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'labels.dart';
import 'labels_en.dart';

class KoLabels extends EnLabels {
  /// [saintNames] vem do `santoral_names.json` da pasta de conteúdo do ko.
  const KoLabels([super.saintNames = const {}]);

  @override
  String get cacheId => 'KoLabels${saintNames.length}';
}

/// Nomes dos santos em coreano (id → nome), do `santoral_names.json` da pasta
/// de conteúdo do ko (`contentPath`).
final santoralNamesKoProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    contentPath('santoral_names.json', AppLanguage.ko),
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Textos do calendário com o app em ko (usado por `liturgyLabelsProvider`).
LiturgyLabels koLiturgyLabels(Ref ref) =>
    KoLabels({...?ref.watch(santoralNamesKoProvider).value});

/// Os nomes em ko ainda carregam? (`liturgicalDayProvider` espera por eles.)
bool koLabelsLoading(Ref ref) => ref.watch(santoralNamesKoProvider).isLoading;
