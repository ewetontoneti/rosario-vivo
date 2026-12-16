import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../core/content_error.dart';
import '../../core/current_day.dart';
import 'package:go_router/go_router.dart';

import '../../core/locale_choice.dart';
import '../../l10n/app_localizations.dart';
import '../liturgy/liturgy_card.dart';
import '../liturgy/saint_card.dart';
import '../novenas/novena_card.dart';
import '../liturgy/liturgy_providers.dart';
import '../rosary/rosary_content.dart';
import '../rosary/rosary_home_screen.dart';
import '../rosary/rosary_script.dart';
import '../rosary/rosary_session.dart';

/// Aba Hoje: a liturgia do dia, o terço do dia e os próximos dias.
class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final todayKey = ref.watch(currentDayProvider);
    final day = DateTime.parse(todayKey);
    final set = ref.watch(mysteryOfDayProvider);
    final contentAsync = ref.watch(rosaryContentProvider);
    final content = contentAsync.value;
    final session = ref.watch(rosarySessionProvider);
    final text = Theme.of(context).textTheme;
    final date = DateFormat(
      longDatePattern(ref.watch(appLanguageProvider)),
      dateLocale(ref.watch(appLanguageProvider)),
    ).format(day);
    return Scaffold(
      appBar: AppBar(title: Text(l.tabToday)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            date[0].toUpperCase() + date.substring(1),
            style: text.headlineSmall,
          ),
          const SizedBox(height: 16),
          if (session != null && !session.finished)
            ContinueRosaryCard(session: session),
          if (content == null && contentAsync.hasError)
            ContentError(onRetry: () => ref.invalidate(rosaryContentProvider)),
          if (content != null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.rosaryToday, style: text.titleMedium),
                    const SizedBox(height: 4),
                    Text(content.setTitle(set), style: text.headlineSmall),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () =>
                            startRosary(context, ref, RosaryKind.terco, set),
                        child: Text(l.rosaryPray),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 8),
          const NovenaCard(),
          const SizedBox(height: 8),
          LiturgyCard(dayKey: todayKey),
          const SizedBox(height: 8),
          SaintCard(dayKey: todayKey),
          const SizedBox(height: 24),
          Text(l.nextDays, style: text.titleMedium),
          const SizedBox(height: 8),
          for (var i = 1; i <= 7; i++) _NextDay(from: day, offset: i),
          ListTile(
            key: const Key('open-month'),
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.calendar_month),
            title: Text(l.monthCalendarOpen),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go('/hoje/mes/${todayKey.substring(0, 7)}'),
          ),
        ],
      ),
    );
  }
}

class _NextDay extends ConsumerWidget {
  const _NextDay({required this.from, required this.offset});

  final DateTime from;
  final int offset;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final date = DateTime(from.year, from.month, from.day + offset);
    final key = DateFormat('yyyy-MM-dd').format(date);
    final lit = ref.watch(liturgicalDayProvider(key));
    final label = DateFormat(
      shortDatePattern(ref.watch(appLanguageProvider)),
      dateLocale(ref.watch(appLanguageProvider)),
    ).format(date);
    return ListTile(
      key: Key('next-day-$key'),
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
      onTap: () => context.go('/hoje/dia/$key'),
    );
  }
}
