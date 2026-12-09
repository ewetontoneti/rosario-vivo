import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/current_day.dart';
import '../../l10n/app_localizations.dart';
import '../rosary/rosary_content.dart';
import '../rosary/rosary_home_screen.dart';
import '../rosary/rosary_script.dart';
import '../rosary/rosary_session.dart';

/// Aba Hoje (provisória até o calendário litúrgico do Plano 3).
class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final day = DateTime.parse(ref.watch(currentDayProvider));
    final set = ref.watch(mysteryOfDayProvider);
    final content = ref.watch(rosaryContentProvider).value;
    final session = ref.watch(rosarySessionProvider);
    final text = Theme.of(context).textTheme;
    final date = DateFormat("EEEE, d 'de' MMMM", 'pt_BR').format(day);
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
                        onPressed: () {
                          ref
                              .read(rosarySessionProvider.notifier)
                              .start(RosaryKind.terco, set);
                          context.go('/terco/rezar');
                        },
                        child: Text(l.rosaryPray),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
