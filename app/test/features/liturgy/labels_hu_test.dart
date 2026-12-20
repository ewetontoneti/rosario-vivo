import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/labels_hu.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';
import 'package:rosario_vivo/features/liturgy/refs_hu.dart';
import 'package:rosario_vivo/features/offering/special_days.dart';
import 'package:rosario_vivo/features/prayers/prayers_content.dart';
import 'package:rosario_vivo/l10n/app_localizations_hu.dart';

import '../../helpers/app_harness.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

const _readingFiles = [
  'assets/conteudo/leituras.json',
  'assets/conteudo/leituras_propias.json',
  'assets/conteudo/leituras_propias.en.json',
  'assets/conteudo/leituras_propias.hu.json',
];

Map<String, List<Reading>> _readingsOf(List<String> files) {
  final all = <String, List<Reading>>{};
  for (final f in files) {
    for (final e in parseReadings(File(f).readAsStringSync()).entries) {
      all.putIfAbsent(e.key, () => e.value);
    }
  }
  return all;
}

Map<String, dynamic> _json(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

CalendarRules _rules(String code) => rulesFromJson(
  File('assets/conteudo/calendarios/$code.json').readAsStringSync(),
);

/// Marcas de nomes em outra língua (francês, português, inglês, italiano,
/// polonês, alemão).
final _foreign = RegExp(
  r'\b(Saint|Sainte|Notre|Dame|São|Nossa|Beato|Our Lady|Blessed|Domenica|San|Santa|Santo|Nuestra Señora|Madonna|Hl\.|Heilige|Sonntag)\b|Św\.|\bSt\.',
  unicode: true,
);

/// Szent László (27/6) é festa na Hungria, mas não achamos fonte para as
/// leituras próprias (o Igenaptár só mostra dez/2026 a nov/2027, e em 2027
/// o dia cai num domingo). Fica com as leituras do dia (fallback); ver
/// docs/pesquisa/hu/relatorio-hu.md.
const _semLeiturasProprias = {'ladislaus_of_hungary_king'};

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final names = _json(
    'assets/conteudo/hu/santoral_names.json',
  ).cast<String, String>();
  final table = _readingsOf(_readingFiles);
  final hu = _rules('HU');
  final labels = HuLabels(names);

  test('refHu_converts_books_like_the_Hungarian_lectionary', () {
    expect(refHu('Jo 3,16-18'), 'Jn 3,16-18');
    expect(refHu('At 2,1-11'), 'ApCsel 2,1-11');
    expect(refHu('Rm 8,31b-39'), 'Róm 8,31b-39');
    expect(refHu('Lc 1,26-38'), 'Lk 1,26-38');
    expect(refHu('Mc 16,15-20'), 'Mk 16,15-20');
    expect(refHu('Gn 49,2.8-10'), 'Ter 49,2.8-10');
    expect(refHu('Ex 24,3-8'), 'Kiv 24,3-8');
    expect(refHu('Dt 6,4-9'), 'MTörv 6,4-9');
    expect(refHu('Ap 11,19a; 12,1-6a.10ab'), 'Jel 11,19a; 12,1-6a.10ab');
    expect(refHu('1Cor 7,25-35'), '1Kor 7,25-35');
    expect(refHu('1Sm 3,3-10.19'), '1Sám 3,3-10.19');
    expect(refHu('1Pd 2,4-9'), '1Pét 2,4-9');
    expect(refHu('1Ts 5,16-24'), '1Tessz 5,16-24');
    expect(refHu('Hb 4,14-16'), 'Zsid 4,14-16');
    expect(refHu('Sb 3,1-9'), 'Bölcs 3,1-9');
    expect(refHu('Eclo 3,2-6.12-14'), 'Sir 3,2-6.12-14');
    expect(refHu('Ecl 1,2; 2,21-23'), 'Préd 1,2; 2,21-23');
    expect(refHu('Is 7,10-14'), 'Iz 7,10-14');
    expect(refHu('Jn 3,1-10'), 'Jón 3,1-10');
    expect(refHu('Jó 19,1.23-27a'), 'Jób 19,1.23-27a');
    expect(refHu('Pr 8,22-35'), 'Péld 8,22-35');
    expect(
      refHu('Mt 1,16.18-21.24a ou Lc 2,41-51'),
      'Mt 1,16.18-21.24a vagy Lk 2,41-51',
    );
    expect(refHu('Ap 12,10-12a e 13,1'), 'Jel 12,10-12a és 13,1');
  });

  test('refHu_psalms_keep_the_greek_number_like_Igenaptar', () {
    // Igenaptár (MKPK), 24/12/2026: "Zsolt 88" para o Sl 89 hebraico.
    expect(
      refHu('Sl 71(72),1-2.3-4.7-8.17 (R. 7)'),
      'Zsolt 71,1-2.3-4.7-8.17 (V. 7)',
    );
    expect(refHu('Sl 22(23),1-3a.3b-4.5.6'), 'Zsolt 22,1-3a.3b-4.5.6');
    expect(refHu('Sl 149,1-2.3-4'), 'Zsolt 149,1-2.3-4');
  });

  test('refHu_odd_spellings_of_the_data', () {
    // Variantes reais de `leituras.json`: refrão sem ponto ou com ":",
    // "cf" sem ponto ou com maiúscula, numeração grega e um "l" no lugar de 1.
    expect(
      refHu('Sl 67(68),10-11.20-21 (R 33a)'),
      'Zsolt 67,10-11.20-21 (V. 33a)',
    );
    expect(
      refHu('Sl 121(122),1-2.3-4a.4b-5.6-7.8-9 (R:.1)'),
      'Zsolt 121,1-2.3-4a.4b-5.6-7.8-9 (V. 1)',
    );
    expect(refHu('Sl 65(66),1-3a.4-5 (R . 1)'), 'Zsolt 65,1-3a.4-5 (V. 1)');
    expect(
      refHu('Sl 127(128),1-2.3.4-5 (R. cf 1a)'),
      'Zsolt 127,1-2.3.4-5 (V. vö. 1a)',
    );
    expect(
      refHu('Sl 71(72),1-2.3-4ab.7-8 (R. Cf. 11)'),
      'Zsolt 71,1-2.3-4ab.7-8 (V. vö. 11)',
    );
    expect(
      refHu('Dt 32,18-19.20.21 (R. cf.18a)'),
      'MTörv 32,18-19.20.21 (V. vö. 18a)',
    );
    expect(refHu('Eclo 2,1-13 (gr. 1-11)'), 'Sir 2,1-13 (gör. 1-11)');
    expect(refHu('Gn 32,23-33 (hebr. 22-33)'), 'Ter 32,23-33 (héb. 22-33)');
    expect(
      refHu('Sl 23(24),l-2.3-4ab.5-6 (R. cf. 6)'),
      'Zsolt 23,1-2.3-4ab.5-6 (V. vö. 6)',
    );
    expect(
      refHu('Sl 113B(115),1-2.3-4.15-16 (R. 1)'),
      'Zsolt 113B,1-2.3-4.15-16 (V. 1)',
    );
    expect(
      refHu('Sl 104(105),1-2 (R. cf. Sl 68[69],33)'),
      'Zsolt 104,1-2 (V. vö. Zsolt 68,33)',
    );
  });

  test('every_reference_of_all_data_converts_without_unknown_book', () {
    final all = _readingsOf([
      ..._readingFiles,
      'assets/conteudo/leituras_propias.pt_PT.json',
      'assets/conteudo/leituras_propias.fr.json',
      'assets/conteudo/leituras_propias.it.json',
      'assets/conteudo/leituras_propias.pl.json',
      'assets/conteudo/leituras_propias.de.json',
    ]);
    final bad = <String>[];
    var n = 0;
    for (final e in all.entries) {
      for (final r in e.value) {
        for (final ref in [r.ref, ?r.shortRef]) {
          final out = refHu(ref);
          n++;
          final book = RegExp(
            r'^(\d)?[A-ZÁÉÍÓÖŐÚÜŰ][A-Za-záéíóöőúüű]*',
          ).firstMatch(out.replaceFirst(RegExp(r'^vagy\s+'), ''))?.group(0);
          if (!hungarianBookAbbreviations.contains(book) ||
              RegExp(
                r'\d[(\[]\d|\bSl\b|\bou\b|\(R\b|\b[Cc]f\b|\(gr\.|\(hebr\.|,l-',
              ).hasMatch(out)) {
            bad.add('${e.key}: $ref -> $out');
          }
        }
      }
    }
    expect(n, greaterThan(1000));
    expect(bad, isEmpty);
  });

  test('hu_labels_basic_names', () {
    const l = HuLabels();
    String name(DateTime x, [CalendarRules? r]) =>
        dayOf(x, santoral, rules: r ?? romanRules, labels: l).main.name;
    expect(name(d(2026, 12, 25)), 'Urunk születése: Karácsony');
    expect(name(d(2027, 1, 6)), 'Urunk megjelenése: Vízkereszt');
    expect(name(d(2027, 1, 11)), '1. évközi hét, hétfő');
    expect(name(d(2026, 11, 15)), 'Évközi 33. vasárnap');
    expect(name(d(2026, 11, 29)), 'Advent 1. vasárnapja');
    expect(name(d(2026, 12, 2)), '1. adventi hét, szerda');
    expect(name(d(2026, 12, 18)), 'Adventi köznap, december 18.');
    expect(name(d(2027, 2, 10)), 'Hamvazószerda');
    expect(name(d(2027, 2, 11)), 'Hamvazószerda utáni csütörtök');
    expect(name(d(2027, 2, 14)), 'Nagyböjt 1. vasárnapja');
    expect(name(d(2027, 2, 15)), '1. nagyböjti hét, hétfő');
    expect(name(d(2027, 3, 22)), 'Nagyhétfő');
    expect(name(d(2027, 3, 29)), 'Húsvéthétfő');
    expect(name(d(2027, 3, 30)), 'Húsvét nyolcada, kedd');
    expect(name(d(2027, 5, 2)), 'Húsvét 6. vasárnapja');
    expect(name(d(2027, 1, 3)), 'Karácsony utáni 2. vasárnap');
    expect(name(d(2027, 1, 4)), 'Karácsonyi idő, január 4.');
    expect(name(d(2027, 5, 9), hu), 'Urunk mennybemenetele');
    expect(name(d(2027, 5, 30), hu), startsWith('Krisztus Szent Teste'));
    expect(
      name(d(2027, 5, 20), hu),
      'A mi Urunk, Jézus Krisztus, az örök Főpap',
    );
  });

  test('santoral_names_cover_all_ids', () {
    for (final e in santoral.entries) {
      expect(names[e.id]?.trim(), isNotEmpty, reason: e.id);
    }
  });

  test(
    'hu_labels_name_every_day_2024_2032_in_HU_and_ROMANO',
    () {
      var checked = 0;
      for (final rules in [hu, romanRules]) {
        for (
          var x = d(2024, 1, 1);
          x.year <= 2032;
          x = d(x.year, x.month, x.day + 1)
        ) {
          final a = dayOf(x, santoral, rules: rules, labels: labels);
          for (final c in [a.main, ...a.optional]) {
            expect(c.name.trim(), isNotEmpty, reason: '$x');
            expect(
              c.name,
              isNot(matches(_foreign)),
              reason: '${rules.code} $x ${c.id}: ${c.name}',
            );
            expect(c.name, isNot(contains('Aparecida')), reason: '$x');
          }
          checked++;
        }
      }
      expect(checked, greaterThan(2 * 3200));
    },
    timeout: const Timeout(Duration(minutes: 4)),
  );

  test('HU_rules: Vízkereszt 6/1, Mennybemenetel e Úrnapja no domingo', () {
    String id(DateTime x) =>
        dayOf(x, santoral, rules: hu, labels: labels).main.id;
    expect(id(d(2027, 1, 6)), 'epiphany');
    expect(id(d(2028, 1, 6)), 'epiphany');
    expect(
      dayOf(d(2027, 5, 6), santoral, rules: hu).main.id,
      isNot('ascension_of_the_lord'),
    );
    expect(id(d(2027, 5, 9)), 'ascension_of_the_lord');
    expect(id(d(2027, 5, 30)), 'corpus_christi');
    expect(id(d(2027, 8, 20)), 'stephen_i_of_hungary');
    expect(id(d(2027, 10, 8)), 'our_lady_of_hungary');
    expect(id(d(2027, 11, 19)), 'elizabeth_of_hungary_religious');
    expect(id(d(2027, 9, 24)), 'gerard_sagredo_bishop_martyr');
    expect(id(d(2027, 7, 2)), 'visitation_of_mary');
    expect(id(d(2027, 2, 24)), 'matthias_apostle');
  });

  test('every_proper_id_of_HU_has_a_hungarian_name', () {
    final proper =
        _json('assets/conteudo/calendarios/HU.json')['propio'] as List;
    expect(proper.length, greaterThan(40));
    final pt = _json('assets/conteudo/calendarios/nomes_pt.HU.json');
    for (final e in proper) {
      final id = e['id'] as String;
      final n = labels.saint(id, e['nombre'] as String);
      expect(n.trim(), isNotEmpty, reason: id);
      expect(n, isNot(matches(_foreign)), reason: '$id: $n');
      expect(pt['HU.$id'], isNotNull, reason: id);
    }
  });

  test('no_aparecida_on_12_10_in_HU', () {
    for (final y in [2026, 2027, 2028, 2029, 2030]) {
      final l = dayOf(d(y, 10, 12), santoral, rules: hu, labels: labels);
      for (final c in [l.main, ...l.optional]) {
        expect(c.id, isNot(contains('aparecida')));
        expect(c.name, isNot(contains('Aparecida')));
      }
    }
  });

  test('national_feasts_have_own_readings', () {
    var n = 0;
    for (final e in hu.proper) {
      if (e.grade != 'solenidade' && e.grade != 'festa') continue;
      if (_semLeiturasProprias.contains(e.id)) continue;
      final kinds = table[e.readingKey]?.map((l) => l.kind).toSet();
      expect(kinds, contains(ReadingKind.gospel), reason: e.id);
      expect(kinds, contains(ReadingKind.first), reason: e.id);
      n++;
    }
    expect(n, greaterThanOrEqualTo(15));
  });

  test('national_feast_is_never_without_readings_2026_2030', () {
    final falhas = <String>[];
    for (
      var x = d(2026, 1, 1);
      !x.isAfter(d(2030, 12, 31));
      x = d(x.year, x.month, x.day + 1)
    ) {
      final l = dayOf(x, santoral, rules: hu, labels: labels);
      final t = readingsFor(l, table);
      if (t == null || t.isEmpty) {
        falhas.add(x.toIso8601String().substring(0, 10));
      }
    }
    expect(falhas, isEmpty);
  });

  test('hungarian_readings_url_and_refs', () {
    for (final c in ['HU', 'ROMANO', null]) {
      expect(
        readingsUrlFor(AppLanguage.hu, c),
        'https://igenaptar.katolikus.hu/nap/index.php',
      );
    }
    expect(readingRefFor(AppLanguage.hu, 'Jo 3,16-18'), 'Jn 3,16-18');
  });

  test('idioma e calendário húngaros', () {
    (AppLanguage, String) choose(Locale device, {String? country}) {
      final l = resolveLanguage(device: device);
      return (
        l,
        resolveCalendarCountry(lang: l, device: device, manual: country),
      );
    }

    expect(choose(const Locale('hu', 'HU')), (AppLanguage.hu, 'HU'));
    expect(choose(const Locale('hu', 'RO')), (AppLanguage.hu, 'ROMANO'));
    expect(choose(const Locale('ro', 'HU')), (AppLanguage.hu, 'HU'));
    expect(choose(const Locale('de', 'HU')), (AppLanguage.de, 'ROMANO'));
    expect(choose(const Locale('en', 'HU')), (AppLanguage.en, 'ROMANO'));
  });

  test('anyák napja e Magyarok Nagyasszonya', () {
    // Anyák napja: 1º domingo de maio (2027-05-02, 2028-05-07).
    expect(isMothersDay('HU', DateTime(2027, 5, 2)), isTrue);
    expect(isMothersDay('HU', DateTime(2028, 5, 7)), isTrue);
    expect(isMothersDay('HU', DateTime(2027, 5, 9)), isFalse);
    final l = AppLocalizationsHu();
    expect(
      specialOfferMessage(DateTime(2027, 5, 2), l, country: 'HU'),
      l.offeringInviteMothersDay,
    );
    for (final c in ['HU', 'ROMANO']) {
      expect(
        specialOfferMessage(DateTime(2027, 10, 8), l, country: c),
        l.offeringInviteAparecida,
      );
    }
    expect(l.offeringInviteAparecida, contains('Magyarok Nagyasszonya'));
    expect(
      specialOfferMessage(DateTime(2027, 10, 12), l, country: 'HU'),
      isNot(l.offeringInviteAparecida),
    );
  });

  Future<ProviderContainer> container(String country) async {
    final c = ProviderContainer(
      overrides: await testOverrides(
        prefs: {'pref.language': 'hu', 'pref.calendarCountry': country},
      ),
    );
    addTearDown(c.dispose);
    await c.read(santoralProvider.future);
    await c.read(rulesByCodeProvider.future);
    await c.read(santoralNamesHuProvider.future);
    return c;
  }

  test('app em húngaro carrega o HU e as leituras próprias', () async {
    final c = await container('HU');
    final rules = c.read(calendarRulesProvider);
    expect(rules!.code, 'HU');
    final day = c.read(liturgicalDayProvider('2027-08-20'))!;
    expect(day.main.id, 'stephen_i_of_hungary');
    expect(day.main.rank, Rank.solemnity);
    expect(day.main.name, 'Szent István király, Magyarország fővédőszentje');
    final readings = await c.read(readingsTableProvider.future);
    final r = readingsFor(day, readings)!;
    expect(r.map((x) => x.kind), contains(ReadingKind.gospel));
    expect(
      c.read(liturgicalDayProvider('2027-01-11'))!.main.name,
      '1. évközi hét, hétfő',
    );
    final roman = await container('ROMANO');
    expect(
      roman.read(liturgicalDayProvider('2027-12-08'))!.main.name,
      names['immaculate_conception_of_the_blessed_virgin_mary'],
    );
  });

  test('hu_saint_card_matches_proper_celebration_of_the_country', () async {
    final saints = parseSaints(
      File('assets/conteudo/hu/santos.json').readAsStringSync(),
    );
    String head(String n) => n.split(',').first.trim();
    final c = await container('HU');
    final propio = {for (final e in hu.proper) e.id};
    var checked = 0;
    for (var i = 0; i < 365; i++) {
      final date = DateTime.utc(2027, 1, 1).add(Duration(days: i));
      final key =
          '2027-${date.month.toString().padLeft(2, '0')}-'
          '${date.day.toString().padLeft(2, '0')}';
      final main = c.read(liturgicalDayProvider(key))!.main;
      if (main.rank == Rank.weekday ||
          main.rank == Rank.sunday ||
          main.rank == Rank.optionalMemorial ||
          !propio.contains(main.id)) {
        continue;
      }
      final saint = saints.forKey('HU.${main.id}') ?? saints.forDate(date);
      final a = head(saint!.name);
      final b = head(main.name);
      expect(
        a.startsWith(b) || b.startsWith(a),
        isTrue,
        reason: '$key: ${saint.name} != ${main.name}',
      );
      checked++;
    }
    expect(checked, greaterThanOrEqualTo(15));
  });
}
