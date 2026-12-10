import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/core/current_day.dart';
import 'package:rosario_vivo/core/link_port.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_link_port.dart';
import '../../helpers/fixed_clock.dart';

const aparecida = 'Nossa Senhora da Conceição Aparecida, Padroeira do Brasil';

Future<FakeLinkPort> pumpToday(
  WidgetTester t, {
  required DateTime now,
  FixedClock? clock,
  bool emptyReadings = false,
  bool brokenCalendar = false,
}) async {
  final link = FakeLinkPort();
  await pumpApp(
    t,
    clock: clock ?? FixedClock(now),
    extra: [
      linkPortProvider.overrideWithValue(link),
      if (brokenCalendar)
        santoralProvider.overrideWith((ref) async => throw 'arquivo ruim'),
      if (emptyReadings)
        readingsTableProvider.overrideWith((ref) async => const {}),
    ],
  );
  return link;
}

void main() {
  testWidgets('today_shows_celebration', (t) async {
    final sem = t.ensureSemantics();
    await pumpToday(t, now: DateTime(2027, 10, 12, 9));
    expect(find.text(aparecida), findsOneWidget);
    expect(find.text('Solenidade'), findsWidgets);
    expect(find.text('Evangelho: Jo 2,1-11'), findsOneWidget);
    expect(find.bySemanticsLabel('Cor litúrgica: branco'), findsWidgets);
    sem.dispose();
  });

  testWidgets('weekday_line_and_optional', (t) async {
    await pumpToday(t, now: DateTime(2027, 7, 13, 9));
    expect(
      find.text('Terça-feira da 15ª Semana do Tempo Comum'),
      findsOneWidget,
    );
    expect(find.text('Tempo Comum · 15ª semana · Ano I'), findsOneWidget);
    expect(find.textContaining('Memória facultativa:'), findsOneWidget);
  });

  testWidgets('today_follows_current_day', (t) async {
    final clock = FixedClock(DateTime(2027, 10, 11, 23));
    await pumpToday(t, now: clock.value, clock: clock);
    expect(find.text(aparecida), findsNothing);
    clock.value = DateTime(2027, 10, 12, 0, 1);
    ProviderScope.containerOf(
      t.element(find.byType(MaterialApp)),
    ).read(currentDayProvider.notifier).refresh();
    await t.pumpAndSettle();
    expect(find.text(aparecida), findsOneWidget);
  });

  testWidgets('next_seven_days', (t) async {
    await pumpToday(t, now: DateTime(2027, 10, 12, 9));
    for (var d = 13; d <= 19; d++) {
      final row = find.byKey(Key('next-day-2027-10-$d'));
      await t.scrollUntilVisible(row, 100);
      expect(row, findsOneWidget);
    }
    await t.pumpAndSettle();
    expect(find.byKey(const Key('next-day-2027-10-20')), findsNothing);
    final row = find.byKey(const Key('next-day-2027-10-15'));
    await t.ensureVisible(row);
    await t.pumpAndSettle();
    await t.tap(row);
    await t.pumpAndSettle();
    // O nome aparece no cartão da liturgia e no do santo do dia.
    expect(
      find.text('Santa Teresa de Jesus, virgem e doutora da Igreja'),
      findsWidgets,
    );
    expect(find.text('Memória'), findsOneWidget);
  });

  testWidgets('cnbb_button_opens_link', (t) async {
    final link = await pumpToday(t, now: DateTime(2027, 10, 12, 9));
    final b = find.text('Ler no site da CNBB');
    await t.ensureVisible(b);
    await t.pumpAndSettle();
    await t.tap(b);
    await t.pumpAndSettle();
    expect(link.opened, [
      Uri.parse('https://www.cnbb.org.br/liturgia-diaria/'),
    ]);
  });

  testWidgets('missing_readings_show_cnbb_only', (t) async {
    await pumpToday(t, now: DateTime(2027, 10, 12, 9), emptyReadings: true);
    expect(find.textContaining('Evangelho:'), findsNothing);
    expect(find.text('Ler no site da CNBB'), findsOneWidget);
  });

  testWidgets('credits_on_me_screen', (t) async {
    await pumpToday(t, now: DateTime(2027, 10, 12, 9));
    await t.tap(find.text('Eu'));
    await t.pumpAndSettle();
    final c = find.textContaining('romcal');
    await t.scrollUntilVisible(c, 200);
    expect(c, findsOneWidget);
    final api = find.textContaining('LiturgicalCalendarAPI');
    await t.scrollUntilVisible(api, 200);
    expect(api, findsOneWidget);
  });

  testWidgets('M3: Finados não aparece como Solenidade', (t) async {
    await pumpToday(t, now: DateTime(2027, 11, 2, 9));
    expect(find.text('Comemoração de Todos os Fiéis Defuntos'), findsOneWidget);
    expect(find.text('Solenidade'), findsNothing);
  });

  testWidgets('M4: calendário com defeito ainda mostra o botão da CNBB', (
    t,
  ) async {
    await pumpToday(t, now: DateTime(2027, 10, 12, 9), brokenCalendar: true);
    final b = find.text('Ler no site da CNBB');
    await t.scrollUntilVisible(b, 100);
    expect(b, findsOneWidget);
  });
}
