import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/current_day.dart';
import 'rosary_content.dart';

export 'rosary_content.dart' show MysterySet;

enum RosaryKind { terco, rosarioCompleto, misericordia }

/// Partes do terço que a pessoa pode ligar e desligar.
class RosaryOptions {
  const RosaryOptions({
    this.oferecimento = true,
    this.abertura = true,
    this.oMeuJesus = true,
    this.agradecimento = true,
    this.salveRainha = true,
  });

  final bool oferecimento;

  /// Creio + Pai-Nosso + 3 Ave-Marias + Glória iniciais.
  final bool abertura;
  final bool oMeuJesus;
  final bool agradecimento;
  final bool salveRainha;

  Map<String, Object> toJson() => {
    'oferecimento': oferecimento,
    'abertura': abertura,
    'oMeuJesus': oMeuJesus,
    'agradecimento': agradecimento,
    'salveRainha': salveRainha,
  };

  factory RosaryOptions.fromJson(Map<String, dynamic> j) {
    bool b(String k) => j[k] is bool ? j[k] as bool : true;
    return RosaryOptions(
      oferecimento: b('oferecimento'),
      abertura: b('abertura'),
      oMeuJesus: b('oMeuJesus'),
      agradecimento: b('agradecimento'),
      salveRainha: b('salveRainha'),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is RosaryOptions &&
      other.oferecimento == oferecimento &&
      other.abertura == abertura &&
      other.oMeuJesus == oMeuJesus &&
      other.agradecimento == agradecimento &&
      other.salveRainha == salveRainha;

  @override
  int get hashCode => Object.hash(
    oferecimento,
    abertura,
    oMeuJesus,
    agradecimento,
    salveRainha,
  );
}

/// Um passo do terço: uma oração (ou o anúncio de um mistério).
class RosaryStep {
  const RosaryStep(
    this.prayerId, {
    this.set,
    this.mystery,
    this.bead,
    this.intro,
    this.announce = false,
  });

  /// Id da oração em terco.json, ou 'misterio' no anúncio.
  final String prayerId;
  final MysterySet? set;

  /// 1..5 dentro do conjunto.
  final int? mystery;

  /// 1..10: Ave-Maria (ou "Pela sua dolorosa Paixão") da dezena.
  final int? bead;

  /// 1..3: Ave-Marias da abertura.
  final int? intro;
  final bool announce;
}

/// Monta a lista de passos do terço.
List<RosaryStep> buildRosary(RosaryKind kind, MysterySet set, RosaryOptions o) {
  if (kind == RosaryKind.misericordia) return _mercy();
  final sets = kind == RosaryKind.rosarioCompleto ? MysterySet.values : [set];
  return [
    const RosaryStep('sinal'),
    if (o.oferecimento) const RosaryStep('oferecimento'),
    if (o.abertura) ...[
      const RosaryStep('creio'),
      const RosaryStep('pai_nosso'),
      for (var i = 1; i <= 3; i++) RosaryStep('ave_maria', intro: i),
      const RosaryStep('gloria'),
    ],
    for (final s in sets)
      for (var m = 1; m <= 5; m++) ...[
        RosaryStep('misterio', set: s, mystery: m, announce: true),
        RosaryStep('pai_nosso', set: s, mystery: m),
        for (var b = 1; b <= 10; b++)
          RosaryStep('ave_maria', set: s, mystery: m, bead: b),
        RosaryStep('gloria', set: s, mystery: m),
        if (o.oMeuJesus) RosaryStep('o_meu_jesus', set: s, mystery: m),
      ],
    if (o.agradecimento) const RosaryStep('agradecimento'),
    if (o.salveRainha) const RosaryStep('salve_rainha'),
  ];
}

/// Terço da Misericórdia: roteiro fixo.
List<RosaryStep> _mercy() => [
  const RosaryStep('sinal'),
  const RosaryStep('pai_nosso'),
  const RosaryStep('ave_maria'),
  const RosaryStep('creio'),
  for (var d = 1; d <= 5; d++) ...[
    RosaryStep('eterno_pai', mystery: d),
    for (var b = 1; b <= 10; b++)
      RosaryStep('pela_sua_dolorosa', mystery: d, bead: b),
  ],
  for (var i = 0; i < 3; i++) const RosaryStep('deus_santo'),
];

/// Mistérios do dia: seg/sáb gozosos; ter/sex dolorosos; qua/dom
/// gloriosos; qui luminosos.
MysterySet mysteryOfDay(DateTime day) => switch (day.weekday) {
  DateTime.monday || DateTime.saturday => MysterySet.gozosos,
  DateTime.tuesday || DateTime.friday => MysterySet.dolorosos,
  DateTime.thursday => MysterySet.luminosos,
  _ => MysterySet.gloriosos,
};

/// Mistérios de hoje (muda sozinho quando o dia vira).
final mysteryOfDayProvider = Provider<MysterySet>(
  (ref) => mysteryOfDay(DateTime.parse(ref.watch(currentDayProvider))),
);
