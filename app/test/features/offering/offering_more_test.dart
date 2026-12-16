import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:rosario_vivo/core/site.dart';
import 'package:rosario_vivo/features/life_plan/prayer_log.dart';
import 'package:rosario_vivo/features/offering/milestones.dart';
import 'package:rosario_vivo/features/offering/special_days.dart';
import 'package:rosario_vivo/l10n/app_localizations_pt.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_share_review.dart';
import '../../helpers/fixed_clock.dart';
import 'offering_invite_test.dart' show finishRosary;

String path(WidgetTester t) =>
    GoRouter.of(t.element(find.byType(Scaffold).last)).state.uri.path;

int daysAgo(DateTime now, int n) =>
    now.subtract(Duration(days: n)).millisecondsSinceEpoch;

const _link = '💛 Fazer uma oferta';
final _l = AppLocalizationsPt();

/// Registro do Plano de Vida com [n] dias de terço, de 1/12 em diante.
String lifeLog(int n) => jsonEncode({
  for (var i = 0; i < n; i++)
    DateTime(2026, 11, 1 + i).toIso8601String().substring(0, 10): ['terco'],
});

/// Vai direto para o fim de um rosário completo já terminado.
Future<void> openFullRosaryDone(WidgetTester t) async {
  GoRouter.of(t.element(find.byType(Scaffold).first)).go('/terco/concluido');
  await t.pumpAndSettle();
}

String fullRosarySession() => jsonEncode({
  'kind': 'rosarioCompleto',
  'set': 'gozosos',
  'options': <String, Object>{},
  'index': 100000,
});

void main() {
  test('dias_de_silencio', () {
    for (final d in [
      DateTime(2027, 2, 10),
      DateTime(2027, 3, 26),
      DateTime(2027, 3, 27),
      DateTime(2026, 11, 2),
    ]) {
      expect(isSilentDay(d), isTrue, reason: '$d');
    }
    expect(isSilentDay(DateTime(2027, 3, 28)), isFalse);
    expect(isSilentDay(DateTime(2027, 3, 25)), isFalse);
    // A Semana Santa não pede nada na Sexta e no Sábado Santos.
    expect(isSpecialOfferDay(DateTime(2027, 3, 26)), isFalse);
    expect(isSpecialOfferDay(DateTime(2027, 3, 27)), isFalse);
    expect(isSpecialOfferDay(DateTime(2027, 3, 25)), isTrue);
  });

  testWidgets('dias_de_silencio_no_fim_do_terco', (t) async {
    final now = DateTime(2027, 3, 26, 10);
    await pumpApp(
      t,
      clock: FixedClock(now),
      prefs: {'offer.firstSeenAt': daysAgo(now, 8)},
    );
    await finishRosary(t);
    expect(find.byKey(const ValueKey('offering-invite')), findsNothing);
    expect(find.text(_link), findsNothing);
    expect(find.text('Terço concluído'), findsOneWidget);
  });

  test('novas_datas', () {
    String? msg(DateTime d, {DateTime? first, String? novena}) =>
        specialOfferMessage(d, _l, firstSeen: first, novenaEnd: novena);
    expect(msg(DateTime(2027, 10, 7)), _l.offeringInviteRosaryDay);
    expect(msg(DateTime(2027, 10, 20)), _l.offeringInviteRosaryMonth);
    expect(msg(DateTime(2027, 5, 13)), _l.offeringInviteFatima);
    expect(msg(DateTime(2027, 5, 9)), _l.offeringInviteMothersDay);
    expect(msg(DateTime(2027, 5, 20)), _l.offeringInviteMaryMonth);
    expect(msg(DateTime(2026, 12, 8)), _l.offeringInviteImmaculate);
    expect(msg(DateTime(2027, 5, 16)), _l.offeringInvitePentecost);
    // 12/10 continua Aparecida, não o mês do Rosário.
    expect(msg(DateTime(2027, 10, 12)), _l.offeringInviteAparecida);
    final first = DateTime(2026, 12, 9, 10);
    expect(
      msg(DateTime(2027, 12, 9), first: first),
      _l.offeringInviteAnniversary,
    );
    expect(msg(DateTime(2027, 12, 10), first: first), isNull);
    // No 2º aniversário "faz um ano" seria falso.
    expect(msg(DateTime(2028, 12, 9), first: first), isNull);
    expect(msg(DateTime(2027, 12, 9)), isNull);
    // Prioridade: dia específico > fim de novena > período.
    expect(
      msg(DateTime(2027, 10, 7), novena: 'novena'),
      _l.offeringInviteRosaryDay,
    );
    expect(msg(DateTime(2027, 10, 20), novena: 'novena'), 'novena');
    expect(msg(DateTime(2027, 12, 15), novena: 'novena'), 'novena');
    expect(msg(DateTime(2027, 12, 15)), isNull);
  });

  testWidgets('aniversario_no_fim_do_terco', (t) async {
    final first = DateTime(2026, 12, 9, 10);
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2027, 12, 9, 10)),
      prefs: {'offer.firstSeenAt': first.millisecondsSinceEpoch},
    );
    await finishRosary(t);
    expect(
      find.text('Faz um ano que rezamos juntos! Quer ajudar o Rosário Vivo?'),
      findsOneWidget,
    );
  });

  test('marcos_puros', () {
    PrayerLog log(int n) => {
      for (var i = 0; i < n; i++) 'd$i': {PrayerKind.terco},
    };
    expect(newMilestone(log(6), {}), isNull);
    expect(newMilestone(log(7), {}), Milestone.days7);
    expect(newMilestone(log(7), {Milestone.days7}), isNull);
    expect(newMilestone(log(30), {Milestone.days7}), Milestone.days30);
    expect(newMilestone(log(100), {}), Milestone.rosaries100);
    expect(
      newMilestone({
        for (var i = 0; i < 9; i++) 'd$i': {PrayerKind.novena},
      }, {}),
      isNull,
    );
  });

  testWidgets('conquista_7_dias', (t) async {
    await pumpApp(t, prefs: {'vida.dias': lifeLog(7)});
    await finishRosary(t);
    expect(find.text('Que bênção: 7 dias rezando o terço! 🙏'), findsOneWidget);
    expect(find.text(_link), findsOneWidget);
    await t.tap(find.text('Voltar ao início'));
    await t.pumpAndSettle();
    await finishRosary(t);
    expect(find.text('Que bênção: 7 dias rezando o terço! 🙏'), findsNothing);
    expect(find.text(_link), findsOneWidget);
  });

  testWidgets('conquista_nao_aparece_em_dia_de_silencio', (t) async {
    await pumpApp(
      t,
      clock: FixedClock(DateTime(2026, 11, 2, 10)),
      prefs: {'vida.dias': lifeLog(7)},
    );
    await finishRosary(t);
    expect(find.text('Que bênção: 7 dias rezando o terço! 🙏'), findsNothing);
    expect(find.text(_link), findsNothing);
  });

  testWidgets('convite_no_rosario_completo', (t) async {
    await pumpApp(
      t,
      prefs: {
        'offer.firstSeenAt': daysAgo(kTestNow, 8),
        'terco.sessao': fullRosarySession(),
      },
    );
    await openFullRosaryDone(t);
    expect(
      find.text('Rosário completo! Que bênção. O Rosário Vivo te ajudou hoje?'),
      findsOneWidget,
    );
  });

  testWidgets('convite_do_terco_simples_nao_usa_o_texto_do_completo', (
    t,
  ) async {
    await pumpApp(t, prefs: {'offer.firstSeenAt': daysAgo(kTestNow, 8)});
    await finishRosary(t);
    expect(find.textContaining('Rosário completo!'), findsNothing);
  });

  testWidgets('link_no_fim_das_leituras', (t) async {
    await pumpApp(t);
    GoRouter.of(
      t.element(find.byType(Scaffold).last),
    ).go('/hoje/dia/2026-12-10');
    await t.pumpAndSettle();
    final link = find.widgetWithText(TextButton, _link);
    await t.scrollUntilVisible(link, 300);
    await t.tap(link);
    await t.pumpAndSettle();
    expect(path(t), '/ofertar');
  });

  testWidgets('sem_link_no_fim_das_leituras_em_dia_de_silencio', (t) async {
    await pumpApp(t, clock: FixedClock(DateTime(2027, 3, 26, 10)));
    GoRouter.of(
      t.element(find.byType(Scaffold).last),
    ).go('/hoje/dia/2027-03-27');
    await t.pumpAndSettle();
    await t.drag(find.byType(ListView).first, const Offset(0, -3000));
    await t.pumpAndSettle();
    expect(find.text(_link), findsNothing);
  });

  testWidgets('compartilhar_e_avaliar_na_aba_eu', (t) async {
    final share = FakeSharePort();
    final review = FakeReviewPort();
    await pumpApp(t, share: share, review: review);
    await t.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Eu'),
      ),
    );
    await t.pumpAndSettle();
    final shareItem = find.text('Compartilhar o Rosário Vivo');
    final rateItem = find.text('Avaliar o app');
    await t.scrollUntilVisible(shareItem, 200);
    await t.tap(shareItem);
    await t.pumpAndSettle();
    expect(share.shared, [_l.shareText(kSiteUrl)]);
    expect(share.shared.single, isNot(contains('voz humana')));
    expect(share.shared.single, contains('terço com voz'));
    expect(share.shared.single, contains(kSiteUrl));
    await t.scrollUntilVisible(rateItem, 200);
    await t.tap(rateItem);
    await t.pumpAndSettle();
    expect(review.storeOpens, 1);
    expect(review.requests, 0);
  });

  testWidgets('pedido_de_avaliacao_uma_vez', (t) async {
    final review = FakeReviewPort();
    await pumpApp(t, review: review, prefs: {'avaliacao.tercos': 3});
    await finishRosary(t); // 4º
    expect(review.requests, 0);
    await t.tap(find.text('Voltar ao início'));
    await t.pumpAndSettle();
    await finishRosary(t); // 5º
    expect(review.requests, 1);
    await t.tap(find.text('Voltar ao início'));
    await t.pumpAndSettle();
    await finishRosary(t); // 6º
    expect(review.requests, 1);
  });

  testWidgets('sem_pedido_de_avaliacao_no_dia_do_convite', (t) async {
    final review = FakeReviewPort();
    await pumpApp(
      t,
      review: review,
      prefs: {'avaliacao.tercos': 4, 'offer.firstSeenAt': daysAgo(kTestNow, 8)},
    );
    await finishRosary(t);
    expect(find.byKey(const ValueKey('offering-invite')), findsOneWidget);
    expect(review.requests, 0);
  });

  testWidgets('sem_pedido_de_avaliacao_em_dia_de_silencio', (t) async {
    final review = FakeReviewPort();
    await pumpApp(
      t,
      review: review,
      clock: FixedClock(DateTime(2027, 2, 10, 10)),
      prefs: {'avaliacao.tercos': 4},
    );
    await finishRosary(t);
    expect(review.requests, 0);
  });

  testWidgets('novena_sem_convite_no_modo_igreja', (t) async {
    final now = DateTime(2027, 6, 12, 9);
    await pumpApp(
      t,
      clock: FixedClock(now),
      prefs: {
        'novena.andamento': 'santo_antonio|8|2027-06-11',
        'offer.firstSeenAt': daysAgo(now, 8),
        'terco.modoIgreja': true,
      },
    );
    GoRouter.of(
      t.element(find.byType(Scaffold).last),
    ).go('/oracoes/novenas/santo_antonio');
    await t.pumpAndSettle();
    final b = find.text('Rezei o dia 9');
    await t.scrollUntilVisible(
      b,
      300,
      scrollable: find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await t.tap(b);
    await t.pumpAndSettle();
    expect(find.text('Novena concluída. Deus seja louvado!'), findsOneWidget);
    expect(find.byKey(const ValueKey('offering-invite')), findsNothing);
  });

  testWidgets('barra_360x640_letra_2x_nao_estoura', (t) async {
    t.view.physicalSize = const Size(360, 640);
    t.view.devicePixelRatio = 1.0;
    addTearDown(t.view.reset);
    await pumpApp(t, prefs: {'display.textScale': 2.0});
    expect(t.takeException(), isNull);
    for (final label in ['Hoje', 'Terço', 'Orações', 'Ofertar', 'Eu']) {
      expect(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text(label),
        ),
        findsOneWidget,
        reason: label,
      );
    }
  });
}
