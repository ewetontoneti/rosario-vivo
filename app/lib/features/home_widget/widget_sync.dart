import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:home_widget/home_widget.dart';

import '../../core/current_day.dart';
import '../../core/day_key.dart';
import '../../core/locale_choice.dart';
import '../../l10n/app_localizations.dart';
import '../liturgy/liturgy_providers.dart';
import '../rosary/rosary_content.dart';
import '../rosary/rosary_script.dart';

/// Um dia do atalho do terço na tela inicial.
class WidgetDay {
  const WidgetDay({
    required this.date,
    required this.title,
    required this.color,
  });

  /// 'AAAA-MM-DD'.
  final String date;

  /// Título dos mistérios do dia.
  final String title;

  /// Cor do dia litúrgico, '#RRGGBB'.
  final String color;

  Map<String, String> toJson() => {
    'date': date,
    'title': title,
    'color': color,
  };
}

/// Cor da faixa do atalho para cada cor litúrgica; azul do app se não souber.
String widgetColor(LitColor? c) => switch (c) {
  LitColor.green => '#2E7D4F',
  LitColor.white => '#C9A227',
  LitColor.red => '#B3261E',
  LitColor.purple => '#6B3F7A',
  LitColor.rose => '#C27C8E',
  null => '#1F3A5F',
};

/// Os 7 dias a partir de [from], com os mistérios e a cor de cada um.
List<WidgetDay> widgetDays(
  DateTime from,
  RosaryContent c,
  LitColor? Function(DateTime) colorOf,
) => [
  for (var i = 0; i < 7; i++)
    () {
      final d = DateTime(from.year, from.month, from.day + i);
      return WidgetDay(
        date: dayKey(d),
        title: c.setTitle(mysteryOfDay(d)),
        color: widgetColor(colorOf(d)),
      );
    }(),
];

/// Textos fixos do atalho no idioma do app: o rótulo "Hoje" e os títulos dos
/// quatro mistérios (usados quando ainda não há dados dos dias).
Map<String, String> widgetTexts(RosaryContent c, String today) => {
  'hoje': today,
  for (final m in MysterySet.values) m.name: c.setTitle(m),
};

/// A ponte com o atalho da tela inicial. Nos testes entra uma versão falsa.
abstract class HomeWidgetPort {
  Future<void> save(String key, String value);
  Future<void> update();

  /// O endereço do toque que abriu o app, se foi um.
  Future<Uri?> initialLaunch();

  /// Toques no atalho com o app aberto.
  Stream<Uri?> get clicks;
}

/// Android: usa o `home_widget`.
class AndroidHomeWidget implements HomeWidgetPort {
  @override
  Future<void> save(String key, String value) =>
      HomeWidget.saveWidgetData<String>(key, value);

  @override
  Future<void> update() => HomeWidget.updateWidget(
    qualifiedAndroidName: 'app.rosariovivo.TercoWidgetProvider',
  );

  @override
  Future<Uri?> initialLaunch() => HomeWidget.initiallyLaunchedFromHomeWidget();

  @override
  Stream<Uri?> get clicks => HomeWidget.widgetClicked;
}

/// iPhone e outros: não faz nada.
class NoHomeWidget implements HomeWidgetPort {
  @override
  Future<void> save(String key, String value) async {}

  @override
  Future<void> update() async {}

  @override
  Future<Uri?> initialLaunch() async => null;

  @override
  Stream<Uri?> get clicks => const Stream.empty();
}

final homeWidgetPortProvider = Provider<HomeWidgetPort>(
  (ref) => !kIsWeb && defaultTargetPlatform == TargetPlatform.android
      ? AndroidHomeWidget()
      : NoHomeWidget(),
);

/// Grava os próximos 7 dias para o atalho e pede que ele se redesenhe.
class WidgetSync {
  WidgetSync(this._ref);
  final Ref _ref;

  Future<void> run() async {
    final port = _ref.read(homeWidgetPortProvider);
    try {
      final content = await _ref.read(rosaryContentProvider.future);
      await _ref.read(santoralProvider.future);
      final from = DateTime.parse(_ref.read(currentDayProvider));
      final days = widgetDays(
        from,
        content,
        (d) => _ref.read(liturgicalDayProvider(dayKey(d)))?.main.color,
      );
      final l = lookupAppLocalizations(
        Locale(_ref.read(appLanguageProvider).name),
      );
      await port.save('dias', jsonEncode([for (final d in days) d.toJson()]));
      await port.save(
        'textos',
        jsonEncode(widgetTexts(content, l.widgetToday)),
      );
      await port.update();
    } catch (e) {
      // O atalho é só um extra: nunca deve atrapalhar o app.
      debugPrint('Atalho da tela inicial: $e');
    }
  }
}

final widgetSyncProvider = Provider<WidgetSync>(WidgetSync.new);
