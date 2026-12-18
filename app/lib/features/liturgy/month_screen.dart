import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/locale_choice.dart';
import '../../l10n/app_localizations.dart';
import 'liturgy_card.dart';
import 'liturgy_providers.dart';

/// Todas as chaves `yyyy-MM-dd` do mês.
List<String> monthDayKeys(int year, int month) {
  final days = DateTime(year, month + 1, 0).day;
  final prefix =
      '${year.toString().padLeft(4, '0')}-${month.toString().padLeft(2, '0')}';
  return [
    for (var d = 1; d <= days; d++) '$prefix-${d.toString().padLeft(2, '0')}',
  ];
}

/// A liturgia de todos os dias do mês. [month] é `yyyy-MM`.
class MonthScreen extends ConsumerWidget {
  const MonthScreen({super.key, required this.month});

  final String month;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final parts = month.split('-');
    final year = int.tryParse(parts.first) ?? DateTime.now().year;
    final mon = (parts.length > 1 ? int.tryParse(parts[1]) : null) ?? 1;
    final first = DateTime(year, mon);
    final title = DateFormat(
      monthYearPattern(ref.watch(appLanguageProvider)),
      dateLocale(ref.watch(appLanguageProvider)),
    ).format(first);
    String route(DateTime d) => '/hoje/mes/${DateFormat('yyyy-MM').format(d)}';
    final keys = monthDayKeys(first.year, first.month);
    return Scaffold(
      appBar: AppBar(
        title: Text(title[0].toUpperCase() + title.substring(1)),
        actions: [
          IconButton(
            key: const Key('month-prev'),
            tooltip: l.monthPrevious,
            icon: const Icon(Icons.chevron_left),
            onPressed: () =>
                context.go(route(DateTime(first.year, first.month - 1))),
          ),
          IconButton(
            key: const Key('month-next'),
            tooltip: l.monthNext,
            icon: const Icon(Icons.chevron_right),
            onPressed: () =>
                context.go(route(DateTime(first.year, first.month + 1))),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [for (final k in keys) _MonthDay(dayKey: k)],
      ),
    );
  }
}

class _MonthDay extends ConsumerWidget {
  const _MonthDay({required this.dayKey});

  final String dayKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final lit = ref.watch(liturgicalDayProvider(dayKey));
    final lang = ref.watch(appLanguageProvider);
    // Em inglês, d/M x M/d muda de país: usa o mês por extenso curto.
    final label = DateFormat(
      idiomaNovo(lang)?.monthDay ??
          (lang == AppLanguage.en ? "EEE, MMM d" : "EEE, d/M"),
      dateLocale(lang),
    ).format(DateTime.parse(dayKey));
    return ListTile(
      key: Key('month-day-$dayKey'),
      contentPadding: EdgeInsets.zero,
      leading: lit == null
          ? null
          : Semantics(
              container: true,
              label: AppLocalizations.of(
                context,
              ).colorLabel(lit.main.color.name),
              child: CircleAvatar(
                radius: 8,
                backgroundColor: litColor(lit.main.color),
              ),
            ),
      title: Text(label[0].toUpperCase() + label.substring(1)),
      subtitle: lit == null ? null : Text(lit.main.name),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => context.push('/hoje/dia/$dayKey'),
    );
  }
}
