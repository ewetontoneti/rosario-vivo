/// Textos do calendário litúrgico em vietnamita.
///
/// TODO(vi): escrever os nomes do Tempo (domingos, semanas, festas fixas) em
/// vietnamita e implementar [LiturgyLabels] direto, sem herdar do inglês (modelo:
/// `labels_de.dart`). Enquanto isso, os textos do inglês.
library;

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'labels.dart';
import 'labels_en.dart';

class ViLabels extends EnLabels {
  /// [saintNames] vem do `santoral_names.json` da pasta de conteúdo do vi.
  const ViLabels([super.saintNames = const {}]);

  @override
  String get cacheId => 'ViLabels${saintNames.length}';
}

/// Nomes dos santos em vietnamita (id → nome), do `santoral_names.json` da pasta
/// de conteúdo do vi (`contentPath`).
final santoralNamesViProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    contentPath('santoral_names.json', AppLanguage.vi),
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Textos do calendário com o app em vi (usado por `liturgyLabelsProvider`).
LiturgyLabels viLiturgyLabels(Ref ref) =>
    ViLabels({...?ref.watch(santoralNamesViProvider).value});

/// Os nomes em vi ainda carregam? (`liturgicalDayProvider` espera por eles.)
bool viLabelsLoading(Ref ref) => ref.watch(santoralNamesViProvider).isLoading;
