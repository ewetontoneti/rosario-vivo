/// Textos do calendário litúrgico em húngaro.
///
/// TODO(hu): escrever os nomes do Tempo (domingos, semanas, festas fixas) em
/// húngaro e implementar [LiturgyLabels] direto, sem herdar do inglês (modelo:
/// `labels_de.dart`). Enquanto isso, os textos do inglês.
library;

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'labels.dart';
import 'labels_en.dart';

class HuLabels extends EnLabels {
  /// [saintNames] vem do `santoral_names.json` da pasta de conteúdo do hu.
  const HuLabels([super.saintNames = const {}]);

  @override
  String get cacheId => 'HuLabels${saintNames.length}';
}

/// Nomes dos santos em húngaro (id → nome), do `santoral_names.json` da pasta
/// de conteúdo do hu (`contentPath`).
final santoralNamesHuProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    contentPath('santoral_names.json', AppLanguage.hu),
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Textos do calendário com o app em hu (usado por `liturgyLabelsProvider`).
LiturgyLabels huLiturgyLabels(Ref ref) =>
    HuLabels({...?ref.watch(santoralNamesHuProvider).value});

/// Os nomes em hu ainda carregam? (`liturgicalDayProvider` espera por eles.)
bool huLabelsLoading(Ref ref) => ref.watch(santoralNamesHuProvider).isLoading;
