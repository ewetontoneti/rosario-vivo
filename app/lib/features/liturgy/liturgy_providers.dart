import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import 'calendar.dart';
import 'labels_de.dart';
import 'labels_en.dart';
import 'labels_es.dart';
import 'labels_fr.dart';
import 'labels_it.dart';
import 'labels_pl.dart';
import 'labels_pt_pt.dart';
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
  // Leituras próprias dos países de língua inglesa (só referências).
  try {
    final own = await ref.read(assetTextLoaderProvider)(
      'assets/conteudo/leituras_propias.en.json',
    );
    for (final e in parseReadings(own).entries) {
      table.putIfAbsent(e.key, () => e.value);
    }
  } catch (_) {}
  // Leituras próprias de Portugal e dos países lusófonos (só referências).
  try {
    final own = await ref.read(assetTextLoaderProvider)(
      'assets/conteudo/leituras_propias.pt_PT.json',
    );
    for (final e in parseReadings(own).entries) {
      table.putIfAbsent(e.key, () => e.value);
    }
  } catch (_) {}
  // Leituras próprias dos países francófonos (só referências).
  try {
    final own = await ref.read(assetTextLoaderProvider)(
      'assets/conteudo/leituras_propias.fr.json',
    );
    for (final e in parseReadings(own).entries) {
      table.putIfAbsent(e.key, () => e.value);
    }
  } catch (_) {}
  // Leituras próprias da Itália, de San Marino e de Lugano (só referências).
  // O que o francês já tem (CH.nicholas_of_flue_hermit) fica como está.
  try {
    final own = await ref.read(assetTextLoaderProvider)(
      'assets/conteudo/leituras_propias.it.json',
    );
    for (final e in parseReadings(own).entries) {
      table.putIfAbsent(e.key, () => e.value);
    }
  } catch (_) {}
  // Leituras próprias da Polônia (só referências).
  try {
    final own = await ref.read(assetTextLoaderProvider)(
      'assets/conteudo/leituras_propias.pl.json',
    );
    for (final e in parseReadings(own).entries) {
      table.putIfAbsent(e.key, () => e.value);
    }
  } catch (_) {}
  // Leituras próprias da Alemanha, da Áustria e de Liechtenstein (só
  // referências).
  try {
    final own = await ref.read(assetTextLoaderProvider)(
      'assets/conteudo/leituras_propias.de.json',
    );
    for (final e in parseReadings(own).entries) {
      table.putIfAbsent(e.key, () => e.value);
    }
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

/// Nomes dos santos em inglês (id → nome).
final santoralNamesEnProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    'assets/conteudo/en/santoral_names.json',
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Nomes dos santos em francês (id → nome).
final santoralNamesFrProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    'assets/conteudo/fr/santoral_names.json',
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Nomes dos santos em italiano (id → nome).
final santoralNamesItProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    'assets/conteudo/it/santoral_names.json',
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Nomes dos santos em polonês (id → nome).
final santoralNamesPlProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    'assets/conteudo/pl/santoral_names.json',
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Nomes dos santos em alemão (id → nome).
final santoralNamesDeProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    'assets/conteudo/de/santoral_names.json',
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Nomes dos santos em português de Portugal (id → nome).
final santoralNamesPtPtProvider = FutureProvider<Map<String, String>>((
  ref,
) async {
  final text = await ref.read(assetTextLoaderProvider)(
    'assets/conteudo/pt_PT/santoral_names.json',
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Nomes em inglês das festas próprias dos EUA (o `US.json` os tem em
/// espanhol).
final usNamesEnProvider = FutureProvider<Map<String, String>>((ref) async {
  final text = await ref.read(assetTextLoaderProvider)(
    'assets/conteudo/calendarios/US.en.names.json',
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Nomes em francês das festas próprias do Canadá (o `CA.json` os tem em
/// inglês, e o mesmo calendário serve ao app em inglês e em francês).
final caNamesFrProvider = FutureProvider<Map<String, String>>((ref) async {
  final text = await ref.read(assetTextLoaderProvider)(
    'assets/conteudo/calendarios/CA.fr.names.json',
  );
  return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
});

/// Nomes em italiano das festas da Suíça (o `CH.json` os tem em francês) e do
/// próprio de Lugano: a chave `nomes` de `CH.it.names.json`.
final chNamesItProvider = FutureProvider<Map<String, String>>((ref) async {
  final text = await ref.read(assetTextLoaderProvider)(
    'assets/conteudo/calendarios/CH.it.names.json',
  );
  final j = jsonDecode(text) as Map<String, dynamic>;
  return (j['nomes'] as Map<String, dynamic>).cast<String, String>();
});

/// Nomes em alemão das festas da Suíça (o `CH.json` os tem em francês): a
/// chave `nomes` de `CH.de.names.json`.
final chNamesDeProvider = FutureProvider<Map<String, String>>((ref) async {
  final text = await ref.read(assetTextLoaderProvider)(
    'assets/conteudo/calendarios/CH.de.names.json',
  );
  final j = jsonDecode(text) as Map<String, dynamic>;
  return (j['nomes'] as Map<String, dynamic>).cast<String, String>();
});

/// Nomes em alemão das festas de Luxemburgo (o `LU.json` os tem em francês):
/// a chave `nomes` de `LU.de.names.json`.
final luNamesDeProvider = FutureProvider<Map<String, String>>((ref) async {
  final text = await ref.read(assetTextLoaderProvider)(
    'assets/conteudo/calendarios/LU.de.names.json',
  );
  final j = jsonDecode(text) as Map<String, dynamic>;
  return (j['nomes'] as Map<String, dynamic>).cast<String, String>();
});

/// Nomes em português das festas próprias dos países de língua espanhola
/// (`PAIS.id` → nome). Sem o arquivo, vale o nome em espanhol.
final ptNamesProvider = FutureProvider<Map<String, String>>((ref) async {
  try {
    final text = await ref.read(assetTextLoaderProvider)(
      'assets/conteudo/calendarios/nomes_pt.json',
    );
    return (jsonDecode(text) as Map<String, dynamic>).cast<String, String>();
  } catch (_) {
    return {};
  }
});

/// Textos do calendário no idioma do app. Em espanhol, só vale depois que os
/// nomes carregam ([liturgicalDayProvider] espera por eles).
final liturgyLabelsProvider = Provider<LiturgyLabels>(
  (ref) => switch (ref.watch(appLanguageProvider)) {
    AppLanguage.ptPT => () {
      final code = ref.watch(calendarCountryProvider);
      return PtPtLabels(
        ref.watch(santoralNamesPtPtProvider).value ?? {},
        ref.watch(ptNamesProvider).value ?? {},
        code,
      );
    }(),
    AppLanguage.pt => () {
      final code = ref.watch(calendarCountryProvider);
      if (code == kBrazilCalendar || code == kRomanCalendar) {
        return const PtLabels();
      }
      return PtLabels(ref.watch(ptNamesProvider).value ?? {}, code);
    }(),
    AppLanguage.es => EsLabels(ref.watch(santoralNamesEsProvider).value ?? {}),
    AppLanguage.fr => () {
      final code = ref.watch(calendarCountryProvider);
      final names = {...?ref.watch(santoralNamesFrProvider).value};
      if (code == 'CA') {
        names.addAll(ref.watch(caNamesFrProvider).value ?? {});
      }
      return FrLabels(names);
    }(),
    AppLanguage.it => () {
      final code = ref.watch(calendarCountryProvider);
      final names = {...?ref.watch(santoralNamesItProvider).value};
      if (code == 'CH') {
        names.addAll(ref.watch(chNamesItProvider).value ?? {});
      }
      return ItLabels(names);
    }(),
    AppLanguage.pl => PlLabels({...?ref.watch(santoralNamesPlProvider).value}),
    AppLanguage.de => () {
      final code = ref.watch(calendarCountryProvider);
      final names = {...?ref.watch(santoralNamesDeProvider).value};
      if (code == 'CH') names.addAll(ref.watch(chNamesDeProvider).value ?? {});
      if (code == 'LU') names.addAll(ref.watch(luNamesDeProvider).value ?? {});
      return DeLabels(names);
    }(),
    AppLanguage.en => () {
      final code = ref.watch(calendarCountryProvider);
      final names = {...?ref.watch(santoralNamesEnProvider).value};
      if (code == 'US') {
        names.addAll(ref.watch(usNamesEnProvider).value ?? {});
      }
      return EnLabels(names);
    }(),
  },
);

/// Dia litúrgico de uma data 'AAAA-MM-DD'; null enquanto carrega.
final liturgicalDayProvider = Provider.family<LiturgicalDay?, String>((
  ref,
  key,
) {
  final santoral = ref.watch(santoralProvider).value;
  if (santoral == null) return null;
  // Nomes em espanhol com defeito: segue sem eles (nomes do santoral), em vez
  // de deixar o cartão em branco.
  final esNames = ref.watch(santoralNamesEsProvider);
  if (ref.watch(appLanguageProvider) == AppLanguage.es && esNames.isLoading) {
    return null;
  }
  // Em inglês, espera os nomes em inglês (e os dos EUA, no calendário US).
  if (ref.watch(appLanguageProvider) == AppLanguage.en &&
      (ref.watch(santoralNamesEnProvider).isLoading ||
          (ref.watch(calendarCountryProvider) == 'US' &&
              ref.watch(usNamesEnProvider).isLoading))) {
    return null;
  }
  // Em francês, espera os nomes em francês (e os do Canadá, no calendário CA).
  if (ref.watch(appLanguageProvider) == AppLanguage.fr &&
      (ref.watch(santoralNamesFrProvider).isLoading ||
          (ref.watch(calendarCountryProvider) == 'CA' &&
              ref.watch(caNamesFrProvider).isLoading))) {
    return null;
  }
  // Em italiano, espera os nomes em italiano (e os da Suíça, no calendário CH).
  if (ref.watch(appLanguageProvider) == AppLanguage.it &&
      (ref.watch(santoralNamesItProvider).isLoading ||
          (ref.watch(calendarCountryProvider) == 'CH' &&
              ref.watch(chNamesItProvider).isLoading))) {
    return null;
  }
  // Em polonês, espera os nomes em polonês.
  if (ref.watch(appLanguageProvider) == AppLanguage.pl &&
      ref.watch(santoralNamesPlProvider).isLoading) {
    return null;
  }
  // Em alemão, espera os nomes em alemão (e os da Suíça ou de Luxemburgo).
  if (ref.watch(appLanguageProvider) == AppLanguage.de &&
      (ref.watch(santoralNamesDeProvider).isLoading ||
          (ref.watch(calendarCountryProvider) == 'CH' &&
              ref.watch(chNamesDeProvider).isLoading) ||
          (ref.watch(calendarCountryProvider) == 'LU' &&
              ref.watch(luNamesDeProvider).isLoading))) {
    return null;
  }
  // Em português de Portugal, espera os nomes de Portugal (e os do país, se o
  // calendário for de um país de língua espanhola ou inglesa).
  final code = ref.watch(calendarCountryProvider);
  if (ref.watch(appLanguageProvider) == AppLanguage.ptPT &&
      (ref.watch(santoralNamesPtPtProvider).isLoading ||
          (!kPortugueseCountries.contains(code) &&
              code != kBrazilCalendar &&
              code != kRomanCalendar &&
              ref.watch(ptNamesProvider).isLoading))) {
    return null;
  }
  // Em português com o calendário de outro país, espera os nomes em
  // português (só quando o calendário não é o do Brasil nem o romano).
  if (ref.watch(appLanguageProvider) == AppLanguage.pt &&
      code != kBrazilCalendar &&
      code != kRomanCalendar &&
      ref.watch(ptNamesProvider).value == null) {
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
const vaticanNewsEnUrl = 'https://www.vaticannews.va/en/word-of-the-day.html';
const vaticanNewsPtUrl = 'https://www.vaticannews.va/pt/palavra-do-dia.html';
const liturgiaPtUrl = 'https://liturgia.pt/liturgiadiaria/';
const aelfUrl = 'https://www.aelf.org/';
const usccbUrl = 'https://bible.usccb.org/daily-bible-reading';
const kepLiturgiaUrl = 'https://episkopat.pl/liturgia/';
const schottUrl = 'https://schott.erzabtei-beuron.de/';
const ceiLiturgiaUrl = 'https://www.chiesacattolica.it/liturgia-del-giorno/';

/// Onde ler o texto completo das leituras do dia, por idioma. Em inglês, os
/// EUA ([country] = 'US') têm o site da conferência dos bispos. Em francês,
/// a AELF serve a todos os países (a página do dia traz o calendário de cada um).
/// Em italiano, a «Liturgia del giorno» da CEI (respondeu 200 em 17/12/2026).
/// Em polonês, a página «Liturgia» da Conferência Episcopal Polonesa
/// (respondeu 200 em 17/12/2026; traz as leituras do dia).
/// Em alemão, o Schott-Messbuch online da Abadia de Beuron, com as leituras
/// do dia (respondeu 200 em 17/12/2026; vale para DE, AT, LI, CH e LU).
String readingsUrlFor(AppLanguage language, [String? country]) =>
    switch (language) {
      AppLanguage.pt => cnbbUrl,
      AppLanguage.ptPT => liturgiaPtUrl,
      AppLanguage.es => vaticanNewsEsUrl,
      AppLanguage.en => country == 'US' ? usccbUrl : vaticanNewsEnUrl,
      AppLanguage.fr => aelfUrl,
      AppLanguage.it => ceiLiturgiaUrl,
      AppLanguage.pl => kepLiturgiaUrl,
      AppLanguage.de => schottUrl,
    };
