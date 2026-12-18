import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/content_error.dart';
import '../../core/current_day.dart';
import '../../core/locale_choice.dart';
import '../../l10n/app_localizations.dart';
import '../prayers/prayers_content.dart';
import 'novena_progress.dart';

/// Lista das novenas: as que estão no calendário agora, depois a próxima a
/// começar.
class NovenasScreen extends ConsumerWidget {
  const NovenasScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final lang = ref.watch(appLanguageProvider);
    final novenasAsync = ref.watch(novenasProvider);
    final novenas = novenasAsync.value ?? const <Novena>[];
    final progress = ref.watch(novenaProgressProvider);
    final currentDay = ref.watch(currentDayProvider);
    final today = DateTime.parse(currentDay);
    final running = <String, int>{
      for (final n in novenas) n.id: ?calendarDay(today, n.feast.startIn),
    };
    final starts = {
      for (final n in novenas) n.id: nextStart(today, n.feast.startIn),
    };
    // As que já estão no calendário vêm primeiro, depois a próxima a começar.
    int order(Novena n) => running.containsKey(n.id)
        ? -running[n.id]!
        : starts[n.id]!.difference(today).inDays + 1;
    final sorted = [...novenas]..sort((a, b) => order(a).compareTo(order(b)));
    return Scaffold(
      appBar: AppBar(title: Text(l.novenas)),
      body: novenasAsync.value == null && novenasAsync.hasError
          ? ContentError(onRetry: () => ref.invalidate(novenasProvider))
          : ListView(
              children: [
                for (final n in sorted)
                  ListTile(
                    title: Text(n.title),
                    subtitle: Text(
                      progress?.novenaId == n.id
                          ? l.novenaInProgress(progress!.shownDay(currentDay))
                          : running[n.id] != null
                          ? l.novenaRunningNow(running[n.id]!)
                          : l.novenaStartsOn(
                              lang == AppLanguage.en
                                  ? DateFormat(
                                      'MMM d',
                                      'en',
                                    ).format(starts[n.id]!)
                                  : lang == AppLanguage.de
                                  ? DateFormat(
                                      'd. MMMM',
                                      'de',
                                    ).format(starts[n.id]!)
                                  : DateFormat('dd/MM').format(starts[n.id]!),
                            ),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.go('/oracoes/novenas/${n.id}'),
                  ),
              ],
            ),
    );
  }
}
