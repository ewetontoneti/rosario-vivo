/// Textos do calendário litúrgico em holandês.
///
/// TODO(nl): escrever os nomes do Tempo (domingos, semanas, festas fixas) em
/// holandês e implementar [LiturgyLabels] direto, sem herdar do inglês (modelo:
/// `labels_de.dart`). Enquanto isso, os textos do inglês.
library;

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'labels.dart';
import 'labels_en.dart';

class NlLabels extends EnLabels {
  /// [saintNames] vem do `santoral_names.json` da pasta de conteúdo do nl.
  const NlLabels([super.saintNames = const {}]);

  @override
  String get cacheId => 'NlLabels${saintNames.length}';
}

/// Nomes dos santos em holandês (id → nome), do `santoral_names.json` da pasta
/// de conteúdo do nl (`contentPath`).
final santoralNamesNlProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    contentPath('santoral_names.json', AppLanguage.nl),
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Nomes em holandês das festas da Bélgica (o `BE.json` os tem em francês):
/// a chave `nomes` de `BE.nl.names.json` (como o `CH.de.names.json`).
final beNamesNlProvider = FutureProvider<Map<String, String>>((ref) async {
  final text = await ref.read(assetTextLoaderProvider)(
    'assets/conteudo/calendarios/BE.nl.names.json',
  );
  final j = jsonDecode(text) as Map<String, dynamic>;
  return (j['nomes'] as Map<String, dynamic>).cast<String, String>();
});

/// Textos do calendário com o app em nl (usado por `liturgyLabelsProvider`).
/// Na Bélgica soma os nomes de `BE.nl.names.json`.
LiturgyLabels nlLiturgyLabels(Ref ref) {
  final names = {...?ref.watch(santoralNamesNlProvider).value};
  if (ref.watch(calendarCountryProvider) == 'BE') {
    names.addAll(ref.watch(beNamesNlProvider).value ?? {});
  }
  return NlLabels(names);
}

/// Os nomes em nl ainda carregam? (`liturgicalDayProvider` espera por eles.)
bool nlLabelsLoading(Ref ref) =>
    ref.watch(santoralNamesNlProvider).isLoading ||
    (ref.watch(calendarCountryProvider) == 'BE' &&
        ref.watch(beNamesNlProvider).isLoading);
