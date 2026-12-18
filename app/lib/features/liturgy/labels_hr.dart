/// Textos do calendário litúrgico em croata.
///
/// TODO(hr): escrever os nomes do Tempo (domingos, semanas, festas fixas) em
/// croata e implementar [LiturgyLabels] direto, sem herdar do inglês (modelo:
/// `labels_de.dart`). Enquanto isso, os textos do inglês.
library;

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'labels.dart';
import 'labels_en.dart';

class HrLabels extends EnLabels {
  /// [saintNames] vem do `santoral_names.json` da pasta de conteúdo do hr.
  const HrLabels([super.saintNames = const {}]);

  @override
  String get cacheId => 'HrLabels${saintNames.length}';
}

/// Nomes dos santos em croata (id → nome), do `santoral_names.json` da pasta
/// de conteúdo do hr (`contentPath`).
final santoralNamesHrProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    contentPath('santoral_names.json', AppLanguage.hr),
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Textos do calendário com o app em hr (usado por `liturgyLabelsProvider`).
LiturgyLabels hrLiturgyLabels(Ref ref) =>
    HrLabels({...?ref.watch(santoralNamesHrProvider).value});

/// Os nomes em hr ainda carregam? (`liturgicalDayProvider` espera por eles.)
bool hrLabelsLoading(Ref ref) => ref.watch(santoralNamesHrProvider).isLoading;
