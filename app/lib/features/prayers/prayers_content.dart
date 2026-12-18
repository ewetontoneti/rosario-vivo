import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/assets.dart';
import '../../core/locale_choice.dart';
import '../liturgy/dates.dart';

class PrayerCategory {
  const PrayerCategory(this.id, this.title);
  final String id;
  final String title;
}

class Prayer {
  const Prayer({
    required this.id,
    required this.title,
    required this.category,
    required this.text,
  });
  final String id;
  final String title;
  final String category;
  final String text;
}

class PrayerBook {
  PrayerBook(this.categories, this.prayers)
    : byId = {for (final p in prayers) p.id: p};
  final List<PrayerCategory> categories;
  final List<Prayer> prayers;
  final Map<String, Prayer> byId;

  List<Prayer> inCategory(String id) => [
    for (final p in prayers)
      if (p.category == id) p,
  ];
}

PrayerBook parsePrayerBook(String text) {
  final j = jsonDecode(text) as Map<String, dynamic>;
  return PrayerBook(
    [
      for (final c in j['categorias'] as List)
        PrayerCategory(c['id'] as String, c['titulo'] as String),
    ],
    [
      for (final p in j['oracoes'] as List)
        Prayer(
          id: p['id'] as String,
          title: p['titulo'] as String,
          category: p['categoria'] as String,
          text: p['texto'] as String,
        ),
    ],
  );
}

/// Data da festa de uma novena: fixa (dia e mês) ou móvel.
class NovenaFeast {
  const NovenaFeast.fixed(int this.month, int this.day) : movable = null;
  const NovenaFeast.movable(String this.movable) : month = null, day = null;
  final int? month;
  final int? day;
  final String? movable;

  DateTime feastIn(int year) => switch (movable) {
    null => DateTime.utc(year, month!, day!),
    'pentecostes' => pentecost(year),
    // Sagrado Coração: sexta-feira depois do 2º domingo após Pentecostes.
    'sagradoCoracao' => pentecost(year).add(const Duration(days: 19)),
    _ => throw FormatException('festa móvel desconhecida: $movable'),
  };

  /// A novena acaba na véspera da festa: começa 9 dias antes.
  DateTime startIn(int year) => feastIn(year).subtract(const Duration(days: 9));
}

class NovenaDay {
  const NovenaDay(this.theme, this.text);
  final String theme;
  final String text;
}

class Novena {
  const Novena({
    required this.id,
    required this.title,
    required this.feast,
    required this.opening,
    required this.days,
    required this.closingPrayer,
    required this.closing,
  });
  final String id;
  final String title;
  final NovenaFeast feast;
  final String opening;
  final List<NovenaDay> days;
  final String closingPrayer;
  final List<String> closing;
}

List<Novena> parseNovenas(String text) {
  final j = jsonDecode(text) as Map<String, dynamic>;
  return [
    for (final n in j['novenas'] as List)
      Novena(
        id: n['id'] as String,
        title: n['titulo'] as String,
        feast: switch (n['festa']) {
          {'movel': final String m} => NovenaFeast.movable(m),
          {'mes': final int m, 'dia': final int d} => NovenaFeast.fixed(m, d),
          final f => throw FormatException('festa inválida: $f'),
        },
        opening: n['abertura'] as String,
        days: [
          for (final d in n['dias'] as List)
            NovenaDay(d['tema'] as String, d['texto'] as String),
        ],
        closingPrayer: n['oracaoFinal'] as String,
        closing: [for (final c in n['encerramento'] as List) c as String],
      ),
  ];
}

class SaintOfDay {
  const SaintOfDay(this.name, this.text);
  final String name;
  final String text;
}

class Saints {
  Saints(this._byKey);
  final Map<String, SaintOfDay> _byKey;

  SaintOfDay? forDate(DateTime d) => _byKey['${_two(d.month)}${_two(d.day)}'];

  /// Texto de uma chave qualquer: `MMDD` ou `<PAIS>.<id>` (santo próprio de um
  /// país, com o código do país em maiúsculas, como nas chaves de leituras).
  SaintOfDay? forKey(String key) => _byKey[key];
}

String _two(int n) => n.toString().padLeft(2, '0');

Saints parseSaints(String text) {
  final j = jsonDecode(text) as Map<String, dynamic>;
  return Saints({
    for (final e in j.entries)
      e.key: SaintOfDay(e.value['nome'] as String, e.value['texto'] as String),
  });
}

/// Letras dos 8 idiomas do plano 13 (cada idioma soma as suas no próprio
/// arquivo; repetidas entre idiomas valem a última).
final Map<String, String> _newLanguageLetters = {
  for (final novo in kIdiomasNovos.values) ...novo.searchLetters,
};

/// Minúsculas e sem acento, para a busca (ä, ö, ü viram a, o, u; ß vira ss).
String normalize(String s) {
  const from =
      'áàâãäéèêëíìîïóòôõöúùûüçñąćęłńśźż'; // l10n-ignore: tabela de letras, não é texto da tela
  const to = 'aaaaaeeeeiiiiooooouuuucnacelnszz';
  final b = StringBuffer();
  for (final ch in s.toLowerCase().split('')) {
    // Plano 13: letras de cada idioma novo (`searchLetters` em
    // idiomas/idioma_<código>.dart).
    final extra = _newLanguageLetters[ch];
    if (extra != null) {
      b.write(extra);
      continue;
    }
    if (ch == 'ß') {
      b.write('ss'); // alemão: "Gegrüßet" casa com a busca "gegrusset"
      continue;
    }
    final i = from.indexOf(ch);
    b.write(i < 0 ? ch : to[i]);
  }
  return b.toString();
}

Future<String> Function(String) _load(Ref ref) =>
    ref.read(assetTextLoaderProvider);

final prayerBookProvider = FutureProvider<PrayerBook>(
  (ref) async => parsePrayerBook(
    await _load(ref)(
      contentPath('oracoes.json', ref.watch(appLanguageProvider)),
    ),
  ),
);

/// Novenas cuja festa é só do Brasil: só são oferecidas com o calendário do
/// Brasil (a de Nossa Senhora Aparecida). Em polonês e nos demais idiomas a
/// padroeira tem outro id (Częstochowa: `nossa_senhora_de_czestochowa`).
const brazilOnlyNovenaIds = {'nossa_senhora_aparecida'};

final novenasProvider = FutureProvider<List<Novena>>((ref) async {
  final language = ref.watch(appLanguageProvider);
  final country = ref.watch(calendarCountryProvider);
  final all = parseNovenas(
    await _load(ref)(contentPath('novenas.json', language)),
  );
  if (country == kBrazilCalendar) return all;
  return [
    for (final n in all)
      if (!brazilOnlyNovenaIds.contains(n.id)) n,
  ];
});

final saintsProvider = FutureProvider<Saints>(
  (ref) async => parseSaints(
    await _load(ref)(
      contentPath('santos.json', ref.watch(appLanguageProvider)),
    ),
  ),
);
