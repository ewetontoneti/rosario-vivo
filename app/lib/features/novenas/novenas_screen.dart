import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/current_day.dart';
import '../../l10n/app_localizations.dart';
import '../prayers/prayers_content.dart';
import 'novena_progress.dart';

/// Lista das novenas, a próxima a começar primeiro.
class NovenasScreen extends ConsumerWidget {
  const NovenasScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final novenas = ref.watch(novenasProvider).value ?? const <Novena>[];
    final progress = ref.watch(novenaProgressProvider);
    final currentDay = ref.watch(currentDayProvider);
    final today = DateTime.parse(currentDay);
    final starts = {
      for (final n in novenas) n.id: nextStart(today, n.feast.startIn),
    };
    final sorted = [...novenas]
      ..sort((a, b) => starts[a.id]!.compareTo(starts[b.id]!));
    return Scaffold(
      appBar: AppBar(title: Text(l.novenas)),
      body: ListView(
        children: [
          for (final n in sorted)
            ListTile(
              title: Text(n.title),
              subtitle: Text(
                progress?.novenaId == n.id
                    ? l.novenaInProgress(progress!.shownDay(currentDay))
                    : l.novenaStartsOn(
                        DateFormat('dd/MM').format(starts[n.id]!),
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
