/// Dia litúrgico do Brasil: escolhe a celebração do dia entre o Próprio do
/// Tempo e o santoral, pela Tabela de precedência das Normas Universais
/// (n. 59), com as transferências usadas no Brasil. Regras reescritas a
/// partir do romcal (licença MIT).
library;

import 'dart:convert';

import 'calendar_rules.dart';
import 'dates.dart';
import 'labels.dart';
import 'labels_pt.dart';

export 'calendar_rules.dart';
export 'dates.dart';
export 'labels.dart';
export 'labels_pt.dart';

enum Rank { solemnity, feast, memorial, optionalMemorial, sunday, weekday }

enum LitColor { green, white, red, purple, rose }

class Celebration {
  const Celebration({
    required this.id,
    required this.name,
    required this.rank,
    required this.color,
  });

  final String id;
  final String name;
  final Rank rank;
  final LitColor color;
}

class LiturgicalDay {
  const LiturgicalDay({
    required this.date,
    required this.time,
    required this.main,
    required this.optional,
    required this.readingsKey,
    this.fallbackKey,
  });

  final DateTime date;
  final LiturgicalTime time;
  final Celebration main;

  /// Memórias facultativas do dia (ou lembranças, na Quaresma e de 17 a 24/12).
  final List<Celebration> optional;
  final String readingsKey;

  /// Leituras do dia de semana, se a memória não tiver leituras próprias.
  final String? fallbackKey;
}

class SantoralEntry {
  const SantoralEntry({
    required this.id,
    required this.name,
    required this.month,
    required this.day,
    required this.grade,
    required this.color,
    this.readingKey,
    this.easterOffset,
  });

  final String id;
  final String name;
  final int month;
  final int day;

  /// Festa móvel: dias depois do domingo de Páscoa (0 = Páscoa). Quando
  /// existe, [month] e [day] não valem. Ex.: 27 = sábado depois do 4º domingo
  /// da Páscoa (Nossa Senhora Consoladora dos Aflitos, Luxemburgo).
  final int? easterOffset;

  /// Chave das leituras próprias na tabela (ex.: 'MX.felipe_de_jesus' ou a
  /// MMDD do geral, quando a data mudou). null = pela data (MMDD).
  final String? readingKey;

  /// solenidade | festa_senhor | festa | memoria | facultativa
  final String grade;
  final LitColor color;
}

/// Santos e festas de data fixa (Calendário Romano Geral + Brasil).
class Santoral {
  Santoral(this.entries);

  factory Santoral.fromJson(String source) => Santoral([
    for (final e in jsonDecode(source) as List)
      SantoralEntry(
        id: e['id'] as String,
        name: e['nome'] as String,
        month: e['mes'] as int,
        day: e['dia'] as int,
        grade: e['grau'] as String,
        color: _color(e['cor'] as String),
      ),
  ]);

  final List<SantoralEntry> entries;
  final Map<String, Map<DateTime, List<_Cand>>> _years = {};

  /// O que cai em [day] segundo as regras e o idioma; guardado por ano.
  List<_Cand> _on(DateTime day, CalendarRules rules, LiturgyLabels labels) {
    final key = '${rules.cacheKey}|${labels.cacheId}|${day.year}';
    return (_years[key] ??= _place(this, day.year, rules, labels))[day] ??
        const [];
  }
}

LitColor _color(String c) => switch (c) {
  'red' => LitColor.red,
  'purple' || 'black' => LitColor.purple,
  'rose' => LitColor.rose,
  'green' => LitColor.green,
  _ => LitColor.white,
};

/// Candidata a celebração do dia, com o número da Tabela de precedência
/// (menor vence).
class _Cand {
  const _Cand(this.c, this.prec, this.key);
  final Celebration c;
  final int prec;

  /// Chave das leituras próprias; null = leituras do dia de semana.
  final String? key;
}

DateTime _d(int y, int m, int d) => DateTime.utc(y, m, d);
DateTime _plus(DateTime d, int days) => _d(d.year, d.month, d.day + days);
int _wd(DateTime d) => d.weekday % 7 + 1;
String _two(int n) => n.toString().padLeft(2, '0');

/// Primeiro domingo a partir de [from] (inclusive).
DateTime _sundayFrom(DateTime from) => _plus(from, (8 - _wd(from)) % 7);

/// Sagrada Família: domingo na oitava do Natal; sem domingo, 30/12.
DateTime holyFamily(int year) {
  final s = _sundayFrom(_d(year, 12, 26));
  return s.day <= 31 && s.month == 12 ? s : _d(year, 12, 30);
}

/// Dias de semana cuja leitura muda com o ano do domingo: o Lecionário
/// troca a leitura que acabou de ser lida no domingo. A chave leva o ciclo
/// (".a"); [readingsFor] volta para a chave sem ciclo nos outros anos.
/// Seg. 1ª Advento (ano A: Is 4,2-6), seg. 5ª Quaresma (ano C: Jo 8,12-20),
/// seg. 4ª Páscoa (ano A: Jo 10,11-18), seg. e ter. 18ª Comum (ano A:
/// Mt 14,22-36 e Mt 15,1-2.10-14). Conferido na liturgia diária da CNBB.
const _cycleWeekdays = [
  'advent.week1.2',
  'lent.week5.2',
  'easter.week4.2',
  'ordinary.week18.2.',
  'ordinary.week18.3.',
];

_Cand _temporal(DateTime day, CalendarRules rules, LiturgyLabels labels) {
  final t = timeOf(day, rules: rules);
  final y = day.year;
  final c = t.sundayCycle;
  final wd = t.weekday;
  final e = easter(y);
  _Cand cand(String id, Rank r, LitColor col, int prec, String key) => _Cand(
    Celebration(id: id, name: labels.temporal(id, t, day), rank: r, color: col),
    prec,
    _cycleWeekdays.any(key.startsWith) ? '$key.$c' : key,
  );

  // Solenidades e dias próprios do Tempo.
  if (day == _d(y, 12, 25)) {
    return cand('christmas', Rank.solemnity, LitColor.white, 2, '1225.day');
  }
  if (day == _d(y, 1, 1)) {
    return cand(
      'mary_mother_of_god',
      Rank.solemnity,
      LitColor.white,
      3,
      '0101',
    );
  }
  if (day == epiphany(y, rules.epiphany)) {
    return cand('epiphany', Rank.solemnity, LitColor.white, 2, 'epiphany');
  }
  if (day == baptism(y, rules.epiphany)) {
    return cand(
      'baptism_of_the_lord',
      Rank.feast,
      LitColor.white,
      5,
      'baptism.$c',
    );
  }
  if (day == holyFamily(y)) {
    return cand('holy_family', Rank.feast, LitColor.white, 5, 'holyFamily.$c');
  }
  if (day == ashWednesday(y)) {
    return cand(
      'ash_wednesday',
      Rank.weekday,
      LitColor.purple,
      2,
      'lent.week0.4',
    );
  }
  final fromEaster = day.difference(e).inDays;
  if (fromEaster == (rules.ascensionOnSunday ? 42 : 39)) {
    return cand(
      'ascension_of_the_lord',
      Rank.solemnity,
      LitColor.white,
      2,
      'ascension.$c',
    );
  }
  if (fromEaster == (rules.corpusOnSunday ? 63 : 60)) {
    return cand(
      'corpus_christi',
      Rank.solemnity,
      LitColor.white,
      3,
      'corpusChristi.$c',
    );
  }
  switch (fromEaster) {
    case -7:
      return cand(
        'palm_sunday',
        Rank.sunday,
        LitColor.red,
        2,
        'lent.week6.1.$c',
      );
    case -6 || -5 || -4:
      return cand(
        'holy_week_$wd',
        Rank.weekday,
        LitColor.purple,
        2,
        'lent.week6.$wd',
      );
    case -3:
      return cand(
        'holy_thursday',
        Rank.weekday,
        LitColor.white,
        1,
        'easter.week0.5.day',
      );
    case -2:
      return cand(
        'good_friday',
        Rank.weekday,
        LitColor.red,
        1,
        'easter.week0.6',
      );
    case -1:
      return cand(
        'holy_saturday',
        Rank.weekday,
        LitColor.purple,
        1,
        'easter.week0.7.$c',
      );
    case 0:
      return cand(
        'easter_sunday',
        Rank.solemnity,
        LitColor.white,
        1,
        'easter.week1.1.$c',
      );
    case >= 1 && <= 6:
      return cand(
        'easter_octave_$wd',
        Rank.weekday,
        LitColor.white,
        2,
        'easter.week1.$wd',
      );
    case 7:
      return cand(
        'divine_mercy_sunday',
        Rank.sunday,
        LitColor.white,
        2,
        'easter.week2.1.$c',
      );
    case 49:
      return cand(
        'pentecost_sunday',
        Rank.solemnity,
        LitColor.red,
        2,
        'easter.week8.1.$c',
      );
    case 56:
      return cand(
        'most_holy_trinity',
        Rank.solemnity,
        LitColor.white,
        3,
        'mostHolyTrinity.$c',
      );
    case 68:
      return cand(
        'sacred_heart_of_jesus',
        Rank.solemnity,
        LitColor.white,
        3,
        'sacredHeartOfJesus.$c',
      );
  }
  if (day == _plus(firstAdvent(y), -7)) {
    return cand(
      'christ_the_king',
      Rank.solemnity,
      LitColor.white,
      3,
      'ordinary.week34.1.$c',
    );
  }

  final w = t.week;
  switch (t.season) {
    case Season.advent:
      if (wd == 1) {
        return cand(
          'advent_${w}_sunday',
          Rank.sunday,
          w == 3 ? LitColor.rose : LitColor.purple,
          2,
          'advent.week$w.1.$c',
        );
      }
      final late = day.month == 12 && day.day >= 17;
      return cand(
        'advent_${w}_$wd',
        Rank.weekday,
        LitColor.purple,
        late ? 9 : 13,
        late
            ? (day.day == 24 ? '1224.day' : '12${_two(day.day)}')
            : 'advent.week$w.$wd',
      );
    case Season.christmas:
      if (day.month == 12) {
        return cand(
          'christmas_octave_${day.day}',
          Rank.weekday,
          LitColor.white,
          9,
          '12${_two(day.day)}',
        );
      }
      if (day.isBefore(epiphany(y, rules.epiphany))) {
        return cand(
          'before_epiphany_${day.day}',
          Rank.weekday,
          LitColor.white,
          13,
          '01${_two(day.day)}',
        );
      }
      return cand(
        'after_epiphany_$wd',
        Rank.weekday,
        LitColor.white,
        13,
        'christmas.week2.$wd',
      );
    case Season.lent:
      if (wd == 1) {
        return cand(
          'lent_${w}_sunday',
          Rank.sunday,
          w == 4 ? LitColor.rose : LitColor.purple,
          2,
          'lent.week$w.1.$c',
        );
      }
      return cand(
        'lent_${w}_$wd',
        Rank.weekday,
        LitColor.purple,
        9,
        'lent.week$w.$wd',
      );
    case Season.easter:
      if (wd == 1) {
        return cand(
          'easter_${w}_sunday',
          Rank.sunday,
          LitColor.white,
          2,
          'easter.week$w.1.$c',
        );
      }
      return cand(
        'easter_${w}_$wd',
        Rank.weekday,
        LitColor.white,
        13,
        'easter.week$w.$wd',
      );
    case Season.ordinary:
      if (wd == 1) {
        return cand(
          'ordinary_${w}_sunday',
          Rank.sunday,
          LitColor.green,
          6,
          'ordinary.week$w.1.$c',
        );
      }
      return cand(
        'ordinary_${w}_$wd',
        Rank.weekday,
        LitColor.green,
        13,
        'ordinary.week$w.$wd.${t.weekdayYear == 1 ? 'odd' : 'even'}',
      );
    case Season.triduum:
      throw StateError('Triduum handled earlier: $day');
  }
}

int _precOf(String grade) => switch (grade) {
  'solenidade' => 3,
  'festa_senhor' => 5,
  'festa' => 7,
  'memoria' => 10,
  _ => 12,
};

Rank _rankOf(String grade) => switch (grade) {
  'solenidade' => Rank.solemnity,
  'festa_senhor' || 'festa' => Rank.feast,
  'memoria' => Rank.memorial,
  _ => Rank.optionalMemorial,
};

/// Leituras próprias pela data (MMDD). Memórias só as têm quando a tabela
/// traz aquela data; senão ficam com o dia de semana (fallbackKey).
String? _ownKey(SantoralEntry e) =>
    e.readingKey ??
    switch (e.grade) {
      'facultativa' => null,
      _ => switch (e.id) {
        'assumption_of_the_blessed_virgin_mary' => 'assumption.day',
        'annunciation_of_the_lord' => 'annunciation',
        _ => '${_two(e.month)}${_two(e.day)}',
      },
    };

/// Distribui o santoral no ano [y], com as transferências.
Map<DateTime, List<_Cand>> _place(
  Santoral s,
  int y,
  CalendarRules rules,
  LiturgyLabels labels,
) {
  final out = <DateTime, List<_Cand>>{};
  final e = easter(y);
  final palm = _plus(e, -7);
  final mercy = _plus(e, 7);
  bool inHolyWeekOrOctave(DateTime d) => !d.isBefore(palm) && !d.isAfter(mercy);
  bool impeded(DateTime d) =>
      _temporal(d, rules, labels).prec <= 2 ||
      (out[d]?.any((c) => c.c.rank == Rank.solemnity) ?? false);

  void add(DateTime d, _Cand c) => (out[d] ??= []).add(c);

  // Santoral do país: o geral sem o que ele não celebra, mais o próprio
  // (que substitui o geral de mesmo id).
  final properIds = {for (final p in rules.proper) p.id};
  final entries = [
    for (final x in s.entries)
      if (!rules.removed.contains(x.id) && !properIds.contains(x.id)) x,
    ...rules.proper,
  ];

  for (final x in entries) {
    var date = x.easterOffset != null
        ? _plus(e, x.easterOffset!)
        : _d(y, x.month, x.day);
    final isSunday = _wd(date) == 1;
    if (rules.toSunday.contains(x.id) && !isSunday) {
      switch (x.id) {
        // Brasil: Pedro e Paulo, Assunção e Todos os Santos vão para o
        // domingo. Pedro e Paulo: o domingo de 28/6 a 4/7 (2024 → 30/6,
        // 2026 → 28/6, 2027 → 4/7; liturgia diária da CNBB e gcatholic.org).
        case 'peter_and_paul_apostles':
          date = _sundayFrom(_d(y, 6, 28));
        case 'assumption_of_the_blessed_virgin_mary':
          date = _sundayFrom(_d(y, 8, 15));
        // Se 2/11 (Finados) é domingo, Todos os Santos fica no sábado, 1/11
        // (gcatholic.org, Brasil 2025).
        case 'all_saints':
          if (!(rules.allSaintsSaturdayWhenNov2Sunday &&
              _wd(_d(y, 11, 2)) == 1)) {
            date = _sundayFrom(_d(y, 11, 1));
          }
        default:
          date = _sundayFrom(date);
      }
    }
    // Solenidade no mesmo dia de uma solenidade do Tempo (ex.: São João
    // Batista e Sagrado Coração em 2022 e 2033): antecipada para a véspera,
    // como a Santa Sé decidiu em 2022.
    if (x.grade == 'solenidade' && _temporal(date, rules, labels).prec == 3) {
      date = _plus(date, -1);
    }
    // Brasil: a Imaculada Conceição no domingo do Advento fica no domingo
    // (liturgia diária da CNBB 2024; gcatholic.org, Brasil 2024 e 2030).
    final immaculateOnSunday =
        rules.immaculateKeepsAdventSunday &&
        x.id == 'immaculate_conception_of_the_blessed_virgin_mary' &&
        isSunday;
    if (x.grade == 'solenidade' &&
        !immaculateOnSunday &&
        _temporal(date, rules, labels).prec <= 2) {
      if (x.id == 'joseph_spouse_of_mary' && inHolyWeekOrOctave(date)) {
        date = _plus(palm, -1);
      } else if (x.id == 'annunciation_of_the_lord' &&
          inHolyWeekOrOctave(date)) {
        date = _plus(mercy, 1);
      } else {
        while (impeded(date)) {
          date = _plus(date, 1);
        }
      }
    }
    add(
      date,
      _Cand(
        Celebration(
          id: x.id,
          name: labels.saint(x.id, x.name),
          rank: _rankOf(x.grade),
          color: x.color,
        ),
        immaculateOnSunday ? 1 : _precOf(x.grade),
        _ownKey(x),
      ),
    );
  }

  // Memórias móveis.
  add(
    _plus(pentecost(y), 1),
    _Cand(
      Celebration(
        id: 'mary_mother_of_the_church',
        name: labels.saint('mary_mother_of_the_church', ''),
        rank: Rank.memorial,
        color: LitColor.white,
      ),
      10,
      'maryMotherOfTheChurch',
    ),
  );
  add(
    _plus(e, 69),
    _Cand(
      Celebration(
        id: 'immaculate_heart_of_mary',
        name: labels.saint('immaculate_heart_of_mary', ''),
        rank: Rank.memorial,
        color: LitColor.white,
      ),
      10,
      'immaculateHeartOfMary',
    ),
  );
  return out;
}

const _movableMemorials = {
  'mary_mother_of_the_church',
  'immaculate_heart_of_mary',
};

LiturgicalDay dayOf(
  DateTime date,
  Santoral santoral, {
  CalendarRules rules = brazilRules,
  LiturgyLabels labels = const PtLabels(),
}) {
  final day = _d(date.year, date.month, date.day);
  final temp = _temporal(day, rules, labels);
  // Empate de memórias: a memória móvel de Nossa Senhora (Mãe da Igreja,
  // Imaculado Coração) vence a memória fixa (gcatholic.org, Brasil 2025).
  int movable(_Cand c) => _movableMemorials.contains(c.c.id) ? 0 : 1;
  final cands = [...santoral._on(day, rules, labels)]
    ..sort((a, b) {
      final p = a.prec.compareTo(b.prec);
      return p != 0 ? p : movable(a).compareTo(movable(b));
    });
  var main = temp;
  if (cands.isNotEmpty &&
      cands.first.prec < temp.prec &&
      cands.first.prec < 12) {
    main = cands.first;
  }
  // Facultativas só num dia de semana comum; na Quaresma e de 17 a 24/12
  // (dias de precedência 9) as memórias viram lembrança.
  final optional = <Celebration>[
    if (identical(main, temp) && temp.prec >= 9)
      for (final c in cands)
        if (c.prec >= 10) c.c,
  ];
  var key = main.key ?? temp.key!;
  if (main.c.id == 'transfiguration_of_the_lord') {
    key = '$key.${timeOf(day, rules: rules).sundayCycle}';
  }
  return LiturgicalDay(
    date: day,
    time: timeOf(day, rules: rules),
    main: main.c,
    optional: optional,
    readingsKey: key,
    // Brasil: só memória cai no dia de semana (comportamento antigo). Nos
    // outros calendários, qualquer celebração do santoral sem leituras
    // próprias (festa nacional, p. ex.) também cai no dia de semana.
    fallbackKey:
        main.c.rank == Rank.memorial ||
            (rules.code != 'BR' && !identical(main, temp))
        ? temp.key
        : null,
  );
}
