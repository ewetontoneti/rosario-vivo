import 'dart:convert';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rosario_vivo/app.dart';
import 'package:rosario_vivo/core/current_day.dart';
import 'package:rosario_vivo/core/day_key.dart';
import 'package:rosario_vivo/core/router.dart';
import 'package:rosario_vivo/features/home_widget/widget_sync.dart';
import 'package:rosario_vivo/features/liturgy/liturgy_providers.dart';
import 'package:rosario_vivo/features/rosary/rosary_content.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/fake_home_widget.dart';
import '../../helpers/fixed_clock.dart';

String _path(WidgetTester t) {
  final c = ProviderScope.containerOf(t.element(find.byType(RosarioVivoApp)));
  return c.read(routerProvider).routeInformationProvider.value.uri.path;
}

void main() {
  test('widget_days_sete_dias', () async {
    final c = ProviderContainer(overrides: await testOverrides());
    addTearDown(c.dispose);
    final content = RosaryContent.fromJson(
      jsonDecode(File('assets/conteudo/terco.json').readAsStringSync())
          as Map<String, dynamic>,
    );
    await c.read(santoralProvider.future);
    final days = widgetDays(
      DateTime(2026, 12, 14),
      content,
      (d) => c.read(liturgicalDayProvider(dayKey(d)))?.main.color,
    );
    expect(days, hasLength(7));
    expect(days.map((d) => d.date), [
      '2026-12-14',
      '2026-12-15',
      '2026-12-16',
      '2026-12-17',
      '2026-12-18',
      '2026-12-19',
      '2026-12-20',
    ]);
    expect(days.first.title, content.setTitle(MysterySet.gozosos));
    // 14/12 é memória de São João da Cruz (branco); 15/12 é Advento (roxo).
    expect(days[0].color, '#C9A227');
    expect(days[1].color, '#6B3F7A');
    expect(days.first.toJson()['date'], '2026-12-14');
  });

  testWidgets('sincroniza_ao_abrir', (t) async {
    final fake = FakeHomeWidget();
    await pumpApp(t, homeWidget: fake);
    expect(fake.saved.containsKey('dias'), isTrue);
    expect(fake.updates, greaterThan(0));
    final list = jsonDecode(fake.saved['dias']!) as List;
    expect(list, hasLength(7));
    expect((list.first as Map)['date'], '2026-12-09');
  });

  testWidgets('textos_do_atalho_em_portugues', (t) async {
    final fake = FakeHomeWidget();
    await pumpApp(t, homeWidget: fake);
    final m = jsonDecode(fake.saved['textos']!) as Map;
    expect(m['hoje'], 'Hoje');
    expect(m['gozosos'], contains('Gozosos'));
  });

  testWidgets('textos_do_atalho_em_espanhol', (t) async {
    final fake = FakeHomeWidget();
    await pumpApp(t, homeWidget: fake, prefs: {'pref.language': 'es'});
    final m = jsonDecode(fake.saved['textos']!) as Map;
    expect(m['hoje'], 'Hoy');
    expect(m['gozosos'], contains('Gozosos'));
    expect(m['gozosos'], isNot(contains('Mistérios')));
    expect(
      m.keys,
      containsAll(['gozosos', 'luminosos', 'dolorosos', 'gloriosos']),
    );
  });

  testWidgets('sincroniza_quando_muda_o_dia', (t) async {
    final fake = FakeHomeWidget();
    final clock = FixedClock(kTestNow);
    await pumpApp(t, homeWidget: fake, clock: clock);
    final before = fake.saves.length;
    clock.value = DateTime(2026, 12, 10, 8);
    final c = ProviderScope.containerOf(t.element(find.byType(RosarioVivoApp)));
    c.read(currentDayProvider.notifier).refresh();
    await t.pumpAndSettle();
    expect(fake.saves.length, greaterThan(before));
    final list = jsonDecode(fake.saves.last) as List;
    expect((list.first as Map)['date'], '2026-12-10');
  });

  testWidgets('toque_abre_terco_no_inicio', (t) async {
    final fake = FakeHomeWidget(launch: Uri.parse('rosariovivo://terco'));
    await pumpApp(t, homeWidget: fake);
    expect(_path(t), '/terco');
  });

  testWidgets('toque_abre_terco_com_app_aberto', (t) async {
    final fake = FakeHomeWidget();
    await pumpApp(t, homeWidget: fake);
    expect(_path(t), isNot('/terco'));
    fake.click(Uri.parse('rosariovivo://terco'));
    await t.pumpAndSettle();
    expect(_path(t), '/terco');
  });
}
