import 'dart:convert';
import 'dart:io';

import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/locale_choice.dart';
import 'package:rosario_vivo/features/liturgy/labels_hr.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';
import 'package:rosario_vivo/features/liturgy/refs_hr.dart';
import 'package:rosario_vivo/features/prayers/prayers_content.dart';

import '../../helpers/app_harness.dart';

DateTime d(int y, int m, int dd) => DateTime.utc(y, m, dd);

const _readingFiles = [
  'assets/conteudo/leituras.json',
  'assets/conteudo/leituras_propias.json',
  'assets/conteudo/leituras_propias.hr.json',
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

/// Marcas de nomes em outras línguas (português, inglês, alemão...).
final _foreign = RegExp(
  r'\b(Saint|Sainte|Notre|Dame|São|Nossa|Beato|Our Lady|Blessed|San|Santa|Santo|Hl\.|Heilige|Nuestra Señora|Madonna)\b|Św\.|\bSt\.',
  unicode: true,
);

void main() {
  final santoral = Santoral.fromJson(
    File('assets/conteudo/santoral.json').readAsStringSync(),
  );
  final names = _json(
    'assets/conteudo/hr/santoral_names.json',
  ).cast<String, String>();
  final table = _readingsOf(_readingFiles);
  const croatian = ['HR', 'BA'];
  final labels = HrLabels(names);

  test('refHr_converts_books_like_the_Croatian_lectionary', () {
    expect(refHr('Jo 3,16-18'), 'Iv 3,16-18');
    expect(refHr('At 2,1-11'), 'Dj 2,1-11');
    expect(refHr('Rm 8,31b-39'), 'Rim 8,31b-39');
    expect(refHr('Lc 1,26-38'), 'Lk 1,26-38');
    expect(refHr('Mc 16,15-20'), 'Mk 16,15-20');
    expect(refHr('Gn 49,2.8-10'), 'Post 49,2.8-10');
    expect(refHr('Dt 6,4-9'), 'Pnz 6,4-9');
    expect(refHr('Ap 11,19a; 12,1-6a.10ab'), 'Otk 11,19a; 12,1-6a.10ab');
    expect(refHr('1Cor 7,25-35'), '1Kor 7,25-35');
    expect(refHr('1 Jo 4,7-16'), '1Iv 4,7-16');
    expect(refHr('1Rs 8,22-23.27-30'), '1Kr 8,22-23.27-30');
    expect(refHr('3Jo 5-8'), '3Iv 5-8');
    expect(refHr('1Ts 5,16-24'), '1Sol 5,16-24');
    expect(refHr('Pr 2,1-9'), 'Izr 2,1-9');
    expect(refHr('Is 7,10-14'), 'Iz 7,10-14');
    expect(refHr('Os 2,16b.17b.21-22'), 'Hoš 2,16b.17b.21-22');
    expect(refHr('Jn 3,1-10'), 'Jon 3,1-10');
    expect(refHr('Nm 24,2-7.15-17a'), 'Br 24,2-7.15-17a');
    expect(refHr('Br 3,9-15'), 'Bar 3,9-15');
    expect(refHr('Sf 3,1-2.9-13'), 'Sef 3,1-2.9-13');
    expect(
      refHr('Mt 1,16.18-21.24a ou Lc 2,41-51'),
      'Mt 1,16.18-21.24a ili Lk 2,41-51',
    );
  });

  test('refHr_psalms_use_the_hebrew_number_of_the_Croatian_lectionary', () {
    // hilp.hr, 18/12/2026: "Ps 72,1-2.12-13.18-19" (CNBB: "Sl 71(72)").
    expect(
      refHr('Sl 71(72),1-2.12-13.18-19 (R. 7)'),
      'Ps 72,1-2.12-13.18-19 (Pripj. 7)',
    );
    expect(refHr('Sl 113A(114),1-2.3-4'), 'Ps 114,1-2.3-4');
    expect(
      refHr('Sl 116(117),1-2 (R. Mc 16,15)'),
      'Ps 117,1-2 (Pripj. Mk 16,15)',
    );
  });

  test('refHr_handles_odd_spellings_of_the_data', () {
    expect(refHr('Sl 32(33),1-2 (R 33a)'), 'Ps 33,1-2 (Pripj. 33a)');
    expect(refHr('Sl 18(19),2-5 (R:.1)'), 'Ps 19,2-5 (Pripj. 1)');
    expect(refHr('Sl 18(19),2-5 (R . 1)'), 'Ps 19,2-5 (Pripj. 1)');
    expect(refHr('Sl 33(34),2-9 (R. cf.18a)'), 'Ps 34,2-9 (Pripj. usp. 18a)');
    expect(refHr('Sl 33(34),2-9 (R. cf 18a)'), 'Ps 34,2-9 (Pripj. usp. 18a)');
    expect(refHr('Sl 23(24),l-2'), 'Ps 24,1-2');
    expect(refHr('Eclo 24,1-4 (gr. 1-2)'), 'Sir 24,1-4 (grč. 1-2)');
    expect(refHr('Sl 113A(114),1-2'), 'Ps 114,1-2');
  });

  test('every_reference_of_all_data_converts_without_unknown_book', () {
    final bad = <String>[];
    var n = 0;
    final all = _readingsOf([
      ..._readingFiles,
      'assets/conteudo/leituras_propias.en.json',
      'assets/conteudo/leituras_propias.fr.json',
      'assets/conteudo/leituras_propias.pt_PT.json',
      'assets/conteudo/leituras_propias.it.json',
      'assets/conteudo/leituras_propias.pl.json',
      'assets/conteudo/leituras_propias.de.json',
    ]);
    for (final e in all.entries) {
      for (final r in e.value) {
        for (final ref in [r.ref, ?r.shortRef]) {
          final out = refHr(ref);
          n++;
          final book = RegExp(
            r'^\d?[A-ZČĆŠŽ][A-Za-zčćšžđ]*',
          ).firstMatch(out.replaceFirst(RegExp(r'^ili\s+'), ''))?.group(0);
          if (!croatianBookAbbreviations.contains(book) ||
              RegExp(
                r'\d[(\[]\d|\bSl\b|\bou\b|\(R[\s.:]|\b[Cc]f\b|,l-|\(gr\.',
              ).hasMatch(out)) {
            bad.add('${e.key}: $ref -> $out');
          }
        }
      }
    }
    expect(n, greaterThan(1000));
    expect(bad, isEmpty);
  });

  test('hr_labels_basic_names', () {
    String name(DateTime x, [CalendarRules? r]) =>
        dayOf(x, santoral, rules: r ?? romanRules, labels: labels).main.name;
    expect(name(d(2026, 12, 25)), 'Božić – Rođenje Gospodinovo');
    expect(name(d(2027, 1, 6)), 'Bogojavljenje');
    expect(name(d(2027, 1, 11)), 'Ponedjeljak 1. tjedna kroz godinu');
    expect(name(d(2026, 11, 15)), 'Trideset i treća nedjelja kroz godinu');
    expect(name(d(2027, 7, 4)), 'Četrnaesta nedjelja kroz godinu');
    expect(name(d(2026, 11, 29)), 'Prva nedjelja došašća');
    expect(name(d(2026, 12, 18)), 'Petak, 18. prosinca');
    expect(name(d(2026, 12, 2)), 'Srijeda 1. tjedna došašća');
    expect(name(d(2027, 2, 14)), 'Prva korizmena nedjelja');
    expect(name(d(2027, 3, 22)), 'Veliki ponedjeljak');
    expect(name(d(2027, 2, 10)), 'Pepelnica');
    expect(name(d(2027, 2, 11)), 'Četvrtak po Pepelnici');
    expect(name(d(2027, 2, 15)), 'Ponedjeljak 1. korizmenog tjedna');
    expect(name(d(2027, 3, 29)), 'Uskrsni ponedjeljak');
    expect(name(d(2027, 3, 30)), 'Utorak u vazmenoj osmini');
    expect(name(d(2027, 4, 6)), 'Utorak 2. vazmenog tjedna');
    expect(name(d(2027, 5, 2)), 'Šesta vazmena nedjelja');
    expect(name(d(2026, 12, 30)), 'Šesti dan božićne osmine');
    expect(name(d(2027, 1, 3)), 'Druga nedjelja po Božiću');
    expect(name(d(2027, 1, 4)), 'Ponedjeljak, 4. siječnja');
    // Hrvatska: Uzašašće i Tijelovo u četvrtak (gcatholic.org i hilp.hr).
    for (final code in croatian) {
      expect(name(d(2026, 5, 14), _rules(code)), 'Uzašašće Gospodinovo');
      expect(name(d(2026, 6, 4), _rules(code)), startsWith('Tijelovo'));
      expect(name(d(2027, 1, 6), _rules(code)), 'Bogojavljenje');
    }
  });

  test('national_calendar_dates_and_grades_from_the_research', () {
    String main(String code, DateTime x) =>
        dayOf(x, santoral, rules: _rules(code), labels: labels).main.id;
    List<String> all(String code, DateTime x) {
      final l = dayOf(x, santoral, rules: _rules(code), labels: labels);
      return [l.main.id, ...l.optional.map((c) => c.id)];
    }

    for (final code in croatian) {
      // Stepinac 10/2 (spomendan), Leopold Mandić 12/5, Marko Križevčanin 7/9,
      // Nikola Tavelić 14/11: hilp.hr 2026.
      expect(main(code, d(2026, 2, 10)), 'aloysius_stepinac_bishop_martyr');
      // Sv. Skolastika passa para 9/2 (gcatholic HR e BA 2026).
      expect(main(code, d(2026, 2, 9)), 'scholastica_of_nursia_virgin');
      expect(
        all(code, d(2026, 2, 10)),
        isNot(contains('scholastica_of_nursia_virgin')),
      );
      expect(main(code, d(2026, 5, 12)), 'leopold_mandic_priest');
      expect(main(code, d(2026, 9, 7)), 'mark_of_krizevci_priest_martyr');
      expect(main(code, d(2026, 11, 14)), 'nicholas_tavelic_priest_martyr');
      // Ćiril i Metod: blagdan 5/7 (hilp.hr 2027), não 14/2.
      expect(
        main(code, d(2027, 7, 5)),
        'cyril_constantine_the_philosopher_monk_and_methodius_michael_of_thessaloniki_bishop',
      );
      expect(
        all(code, d(2026, 2, 14)).where((i) => i.startsWith('cyril_')),
        isEmpty,
      );
      // Bistrička 13/7 (neobvezni spomendan).
      expect(
        all(code, d(2026, 7, 13)),
        contains('our_lady_of_marija_bistrica'),
      );
      // Padroeiros da Europa como blagdan.
      expect(main(code, d(2026, 4, 29)), 'catherine_of_siena_virgin');
      expect(
        main(code, d(2027, 8, 9)),
        'teresa_benedicta_of_the_cross_stein_virgin',
      );
    }
    // Só na Bósnia e Herzegovina (BK BiH, gcatholic.org 2026/2027): Drinske
    // mučenice (spomendan), sv. Ilija (blagdan), Klement Ohridski
    // (neobvezni).
    expect(main('BA', d(2026, 12, 15)), 'drina_martyrs');
    expect(all('HR', d(2026, 12, 15)), isNot(contains('drina_martyrs')));
    expect(main('BA', d(2026, 7, 20)), 'elijah_prophet');
    expect(all('HR', d(2026, 7, 20)), isNot(contains('elijah_prophet')));
    expect(
      all('BA', d(2027, 7, 27)),
      contains('clement_of_ohrid_gorazd_and_companions'),
    );
    // Ivan Merz 10/5 (neobvezni) nos dois países.
    expect(all('HR', d(2027, 5, 10)), contains('ivan_merz'));
    expect(all('BA', d(2027, 5, 10)), contains('ivan_merz'));
  });

  test('santoral_names_cover_all_ids', () {
    for (final e in santoral.entries) {
      expect(names[e.id]?.trim(), isNotEmpty, reason: e.id);
    }
  });

  test(
    'hr_labels_name_every_day_2024_2032_in_HR_BA_and_ROMANO',
    () {
      var checked = 0;
      for (final code in [...croatian, 'ROMANO']) {
        final rules = code == 'ROMANO' ? romanRules : _rules(code);
        for (
          var x = d(2024, 1, 1);
          x.year <= 2032;
          x = d(x.year, x.month, x.day + 1)
        ) {
          final a = dayOf(x, santoral, rules: rules, labels: labels);
          for (final c in [a.main, ...a.optional]) {
            expect(c.name.trim(), isNotEmpty, reason: '$code $x');
            expect(
              c.name,
              isNot(matches(_foreign)),
              reason: '$code $x ${c.id}: ${c.name}',
            );
            expect(c.name, isNot(contains('Aparecida')), reason: '$code $x');
          }
          checked++;
        }
      }
      expect(checked, greaterThan(3 * 3200));
    },
    timeout: const Timeout(Duration(minutes: 4)),
  );

  test('every_proper_id_of_HR_BA_has_croatian_and_portuguese_names', () {
    for (final code in croatian) {
      final proper =
          _json('assets/conteudo/calendarios/$code.json')['propio'] as List;
      final pt = _json('assets/conteudo/calendarios/nomes_pt.$code.json');
      expect(proper, isNotEmpty);
      for (final e in proper) {
        final id = e['id'] as String;
        final n = labels.saint(id, e['nombre'] as String);
        expect(n.trim(), isNotEmpty, reason: '$code $id');
        expect(n, isNot(matches(_foreign)), reason: '$code $id: $n');
        expect((pt['$code.$id'] as String?)?.trim(), isNotEmpty, reason: id);
      }
    }
  });

  test('national_feasts_have_own_readings', () {
    for (final code in croatian) {
      for (final e in _rules(code).proper) {
        if (e.grade != 'solenidade' && e.grade != 'festa') continue;
        final kinds = table[e.readingKey]?.map((l) => l.kind).toSet();
        expect(kinds, contains(ReadingKind.gospel), reason: '$code ${e.id}');
        expect(kinds, contains(ReadingKind.first), reason: '$code ${e.id}');
      }
    }
  });

  test('national_day_is_never_without_readings_2026_2030', () {
    final falhas = <String>[];
    for (final code in croatian) {
      final rules = _rules(code);
      for (
        var x = d(2026, 1, 1);
        !x.isAfter(d(2030, 12, 31));
        x = d(x.year, x.month, x.day + 1)
      ) {
        final l = dayOf(x, santoral, rules: rules, labels: labels);
        final t = readingsFor(l, table);
        if (t == null || t.isEmpty) {
          falhas.add('$code ${x.toIso8601String().substring(0, 10)}');
        }
      }
    }
    expect(falhas, isEmpty);
  });

  test('idioma e calendário croatas (o que o app faz de verdade)', () {
    AppLanguage lang(String l, [String? c]) =>
        resolveLanguage(device: Locale(l, c));
    String cal(String l, [String? c, String? manual]) => resolveCalendarCountry(
      lang: lang(l, c),
      device: Locale(l, c),
      manual: manual,
    );
    // Celular em croata: o idioma é hr em qualquer país.
    for (final c in ['HR', 'BA', 'DE', 'AT', 'RS', null]) {
      expect(lang('hr', c), AppLanguage.hr, reason: '$c');
    }
    expect(cal('hr', 'HR'), 'HR');
    expect(cal('hr', 'BA'), 'BA');
    // Croata na Alemanha, na Áustria ou na Sérvia: calendário romano.
    expect(cal('hr', 'DE'), 'ROMANO');
    expect(cal('hr', 'AT'), 'ROMANO');
    expect(cal('hr', 'RS'), 'ROMANO');
    expect(cal('hr'), 'ROMANO');
    // Bósnio ou sérvio (ou russo) na Bósnia e Herzegovina e na Croácia: hr.
    for (final l in ['bs', 'sr', 'ru']) {
      expect(lang(l, 'BA'), AppLanguage.hr, reason: l);
      expect(cal(l, 'BA'), 'BA', reason: l);
      expect(lang(l, 'HR'), AppLanguage.hr, reason: l);
      expect(cal(l, 'HR'), 'HR', reason: l);
    }
    // Bósnio ou sérvio fora de HR/BA (ou sem país): inglês, como o app faz.
    expect(lang('sr', 'RS'), AppLanguage.en);
    expect(lang('bs'), AppLanguage.en);
    // Inglês ou alemão na Croácia: o idioma do celular e o calendário romano.
    expect(lang('en', 'HR'), AppLanguage.en);
    expect(cal('en', 'HR'), 'ROMANO');
    expect(lang('de', 'HR'), AppLanguage.de);
    expect(cal('de', 'HR'), 'ROMANO');
    // A escolha manual vale com qualquer idioma.
    expect(cal('en', 'US', 'BA'), 'BA');
    expect(cal('hr', 'DE', 'HR'), 'HR');
  });

  test('croatian_readings_url_and_refs', () {
    for (final c in ['HR', 'BA', 'ROMANO', null]) {
      expect(
        readingsUrlFor(AppLanguage.hr, c),
        'https://hilp.hr/liturgija-dana/',
      );
    }
    expect(readingRefFor(AppLanguage.hr, 'Jo 3,16-18'), 'Iv 3,16-18');
  });

  Future<ProviderContainer> container(String lang, String country) async {
    final c = ProviderContainer(
      overrides: await testOverrides(
        prefs: {'pref.language': lang, 'pref.calendarCountry': country},
      ),
    );
    addTearDown(c.dispose);
    await c.read(santoralProvider.future);
    await c.read(rulesByCodeProvider.future);
    await c.read(santoralNamesHrProvider.future);
    return c;
  }

  test('app in Croatian loads HR and BA (not null, not Roman)', () async {
    for (final code in croatian) {
      final c = await container('hr', code);
      final rules = c.read(calendarRulesProvider);
      expect(rules, isNotNull, reason: code);
      expect(rules!.code, code);
      final day = c.read(liturgicalDayProvider('2027-07-05'))!;
      expect(day.main.rank, Rank.feast);
      expect(day.main.name, startsWith('Sv. Ćiril'));
      final readings = await c.read(readingsTableProvider.future);
      expect(readingsFor(day, readings), isNotEmpty);
    }
    final c = await container('hr', 'HR');
    expect(
      c.read(liturgicalDayProvider('2027-01-11'))!.main.name,
      'Ponedjeljak 1. tjedna kroz godinu',
    );
    final roman = await container('hr', 'ROMANO');
    expect(
      roman.read(liturgicalDayProvider('2027-12-08'))!.main.name,
      names['immaculate_conception_of_the_blessed_virgin_mary'],
    );
  });

  test('hr_saint_card_matches_proper_celebration_of_the_country', () async {
    final saints = parseSaints(
      File('assets/conteudo/hr/santos.json').readAsStringSync(),
    );
    String head(String n) => n.split(',').first.split(' (').first.trim();
    for (final code in croatian) {
      final c = await container('hr', code);
      final propio = {
        for (final p
            in (_json('assets/conteudo/calendarios/$code.json')['propio']
                    as List)
                .cast<Map<String, dynamic>>())
          p['id'] as String,
      };
      var checked = 0;
      for (final y in [2026, 2027]) {
        for (var i = 0; i < 365; i++) {
          final date = DateTime.utc(y, 1, 1).add(Duration(days: i));
          final key =
              '$y-${date.month.toString().padLeft(2, '0')}-'
              '${date.day.toString().padLeft(2, '0')}';
          final main = c.read(liturgicalDayProvider(key))!.main;
          if (main.rank == Rank.weekday ||
              main.rank == Rank.sunday ||
              main.rank == Rank.optionalMemorial ||
              !propio.contains(main.id)) {
            continue;
          }
          final saint =
              saints.forKey('$code.${main.id}') ?? saints.forDate(date);
          final a = head(saint!.name);
          final b = head(main.name);
          expect(
            a.startsWith(b) || b.startsWith(a),
            isTrue,
            reason: '$code $key: ${saint.name} != ${main.name}',
          );
          checked++;
        }
      }
      expect(checked, greaterThanOrEqualTo(8), reason: code);
    }
  });
}
