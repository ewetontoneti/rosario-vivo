import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/current_day.dart';
import '../../l10n/app_localizations.dart';
import '../liturgy/month_screen.dart' show monthDayKeys;
import '../supporter/supporter_gate.dart';
import '../supporter/supporter_providers.dart';
import 'prayer_log.dart';

/// Extra do Apoiador: o mês em grade (seg–dom) com os dias rezados.
/// Sem sequência, recorde ou cobrança: só um registro discreto.
class LifePlanScreen extends ConsumerStatefulWidget {
  const LifePlanScreen({super.key});

  @override
  ConsumerState<LifePlanScreen> createState() => _LifePlanScreenState();
}

class _LifePlanScreenState extends ConsumerState<LifePlanScreen> {
  late DateTime _month;

  @override
  void initState() {
    super.initState();
    final today = DateTime.parse(ref.read(currentDayProvider));
    _month = DateTime(today.year, today.month);
  }

  void _move(int delta) =>
      setState(() => _month = DateTime(_month.year, _month.month + delta));

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    if (!ref.watch(isSupporterProvider)) {
      return Scaffold(
        appBar: AppBar(title: Text(l.lifePlanTitle)),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(l.extraLifePlanHint),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => context.push(
                '/eu/apoiador?extra=${SupporterExtra.lifePlan.name}',
              ),
              child: Text(l.supporterInviteOpen),
            ),
          ],
        ),
      );
    }
    final log = ref.watch(prayerLogProvider);
    final notifier = ref.read(prayerLogProvider.notifier);
    final title = DateFormat("MMMM 'de' y", 'pt_BR').format(_month);
    final rosary = notifier.daysWith(
      _month.year,
      _month.month,
      PrayerKind.terco,
    );
    final novena = notifier.daysWith(
      _month.year,
      _month.month,
      PrayerKind.novena,
    );
    final keys = monthDayKeys(_month.year, _month.month);
    final lead = _month.weekday - 1; // semana começa na segunda
    final cells = <String?>[for (var i = 0; i < lead; i++) null, ...keys];
    while (cells.length % 7 != 0) {
      cells.add(null);
    }
    final text = Theme.of(context).textTheme;
    // 2026-12-07 é uma segunda-feira. Na tela, uma letra (S T Q Q S S D);
    // para o leitor de tela, o nome inteiro.
    final weekdays = [
      for (var i = 0; i < 7; i++)
        DateFormat('EEEE', 'pt_BR').format(DateTime(2026, 12, 7 + i)),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(title[0].toUpperCase() + title.substring(1)),
        actions: [
          IconButton(
            key: const Key('life-prev'),
            tooltip: l.monthPrevious,
            icon: const Icon(Icons.chevron_left),
            onPressed: () => _move(-1),
          ),
          IconButton(
            key: const Key('life-next'),
            tooltip: l.monthNext,
            icon: const Icon(Icons.chevron_right),
            onPressed: () => _move(1),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              for (final w in weekdays)
                Expanded(
                  child: Semantics(
                    label: w,
                    excludeSemantics: true,
                    child: Center(
                      child: Text(w[0].toUpperCase(), style: text.labelMedium),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          for (var r = 0; r < cells.length ~/ 7; r++)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final k in cells.sublist(r * 7, r * 7 + 7))
                    Expanded(
                      child: k == null
                          ? const SizedBox(height: 56)
                          : _DayCell(dayKey: k, kinds: log[k] ?? const {}),
                    ),
                ],
              ),
            ),
          const SizedBox(height: 24),
          Text(l.lifePlanRosaryDays(rosary), style: text.titleMedium),
          const SizedBox(height: 8),
          Text(l.lifePlanNovenaDays(novena), style: text.titleMedium),
          if (rosary == 0 && novena == 0) ...[
            const SizedBox(height: 16),
            Text(l.lifePlanEmpty, style: text.bodyLarge),
          ],
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({required this.dayKey, required this.kinds});

  final String dayKey;
  final Set<PrayerKind> kinds;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final color = Theme.of(context).colorScheme.primary;
    final scale = MediaQuery.textScalerOf(context);
    final day = int.parse(dayKey.substring(8));
    final marks = [
      if (kinds.contains(PrayerKind.terco)) l.lifePlanMarkRosary,
      if (kinds.contains(PrayerKind.novena)) l.lifePlanMarkNovena,
    ];
    return Semantics(
      container: true,
      label: [day.toString(), ...marks].join(', '),
      excludeSemantics: true,
      child: ConstrainedBox(
        key: Key('life-day-$dayKey'),
        constraints: const BoxConstraints(minHeight: 56),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('$day'),
            const SizedBox(height: 2),
            Wrap(
              alignment: WrapAlignment.center,
              children: [
                if (kinds.contains(PrayerKind.terco))
                  Icon(Icons.circle, size: scale.scale(10), color: color),
                if (kinds.contains(PrayerKind.novena))
                  Icon(Icons.star, size: scale.scale(12), color: color),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
