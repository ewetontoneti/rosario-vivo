import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'calendar.dart';
import 'labels_es.dart';
import 'readings.dart';
import 'rules_loader.dart';

export 'calendar.dart';
export 'readings.dart';
export 'rules_loader.dart';

final santoralProvider = FutureProvider<Santoral>((ref) async {
  final text = await ref.read(assetTextLoaderProvider)(
    'assets/conteudo/santoral.json',
  );
  return Santoral.fromJson(text);
});

final readingsTableProvider = FutureProvider<Map<String, List<Reading>>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    'assets/conteudo/leituras.json',
  );
  final table = parseReadings(text);
  // Leituras próprias das festas nacionais (chave '<pais>.<id>').
  try {
    final own = await ref.read(assetTextLoaderProvider)(
      'assets/conteudo/leituras_propias.json',
    );
    table.addAll(parseReadings(own));
  } catch (_) {}
  return table;
});

/// Regras do calendário do país escolhido (BR, um país de língua espanhola ou
/// ROMANO); null enquanto os arquivos dos países carregam.
final calendarRulesProvider = Provider<CalendarRules?>((ref) {
  final code = ref.watch(calendarCountryProvider);
  if (code == kBrazilCalendar || code == kRomanCalendar) {
    return rulesForCode(code);
  }
  return ref.watch(rulesByCodeProvider).value?[code];
});

/// Nomes dos santos em espanhol (id → nome).
final santoralNamesEsProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    'assets/conteudo/es/santoral_nombres.json',
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Textos do calendário no idioma do app. Em espanhol, só vale depois que os
/// nomes carregam ([liturgicalDayProvider] espera por eles).
final liturgyLabelsProvider = Provider<LiturgyLabels>(
  (ref) => switch (ref.watch(appLanguageProvider)) {
    AppLanguage.pt => const PtLabels(),
    AppLanguage.es => EsLabels(ref.watch(santoralNamesEsProvider).value ?? {}),
  },
);

/// Dia litúrgico de uma data 'AAAA-MM-DD'; null enquanto carrega.
final liturgicalDayProvider = Provider.family<LiturgicalDay?, String>((
  ref,
  key,
) {
  final santoral = ref.watch(santoralProvider).value;
  if (santoral == null) return null;
  if (ref.watch(appLanguageProvider) == AppLanguage.es &&
      ref.watch(santoralNamesEsProvider).value == null) {
    return null;
  }
  final rules = ref.watch(calendarRulesProvider);
  if (rules == null) return null;
  return dayOf(
    DateTime.parse('${key}T00:00:00Z'),
    santoral,
    rules: rules,
    labels: ref.watch(liturgyLabelsProvider),
  );
});

const cnbbUrl = 'https://www.cnbb.org.br/liturgia-diaria/';
const vaticanNewsEsUrl = 'https://www.vaticannews.va/es/evangelio-de-hoy.html';

/// Onde ler o texto completo das leituras do dia, por idioma.
String readingsUrlFor(AppLanguage language) =>
    language == AppLanguage.es ? vaticanNewsEsUrl : cnbbUrl;
