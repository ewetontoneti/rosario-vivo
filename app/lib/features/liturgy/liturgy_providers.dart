import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'calendar.dart';
import 'readings.dart';

export 'calendar.dart';
export 'readings.dart';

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
  return parseReadings(text);
});

/// Regras do calendário do país escolhido (BR, um país de língua espanhola ou
/// ROMANO).
final calendarRulesProvider = Provider<CalendarRules>(
  (ref) => rulesForCode(ref.watch(calendarCountryProvider)),
);

/// Textos do calendário. Só há português por enquanto; o espanhol entra aqui,
/// escolhido por [appLanguageProvider].
final liturgyLabelsProvider = Provider<LiturgyLabels>(
  (ref) => const PtLabels(),
);

/// Dia litúrgico de uma data 'AAAA-MM-DD'; null enquanto carrega.
final liturgicalDayProvider = Provider.family<LiturgicalDay?, String>((
  ref,
  key,
) {
  final santoral = ref.watch(santoralProvider).value;
  if (santoral == null) return null;
  return dayOf(
    DateTime.parse('${key}T00:00:00Z'),
    santoral,
    rules: ref.watch(calendarRulesProvider),
    labels: ref.watch(liturgyLabelsProvider),
  );
});

const cnbbUrl = 'https://www.cnbb.org.br/liturgia-diaria/';
