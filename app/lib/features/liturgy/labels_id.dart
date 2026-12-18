/// Textos do calendário litúrgico em indonésio.
///
/// TODO(id): escrever os nomes do Tempo (domingos, semanas, festas fixas) em
/// indonésio e implementar [LiturgyLabels] direto, sem herdar do inglês (modelo:
/// `labels_de.dart`). Enquanto isso, os textos do inglês.
library;

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'labels.dart';
import 'labels_en.dart';

class IdLabels extends EnLabels {
  /// [saintNames] vem do `santoral_names.json` da pasta de conteúdo do id.
  const IdLabels([super.saintNames = const {}]);

  @override
  String get cacheId => 'IdLabels${saintNames.length}';
}

/// Nomes dos santos em indonésio (id → nome), do `santoral_names.json` da pasta
/// de conteúdo do id (`contentPath`).
final santoralNamesIdProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    contentPath('santoral_names.json', AppLanguage.id),
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Textos do calendário com o app em id (usado por `liturgyLabelsProvider`).
LiturgyLabels idLiturgyLabels(Ref ref) =>
    IdLabels({...?ref.watch(santoralNamesIdProvider).value});

/// Os nomes em id ainda carregam? (`liturgicalDayProvider` espera por eles.)
bool idLabelsLoading(Ref ref) => ref.watch(santoralNamesIdProvider).isLoading;
