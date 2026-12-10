import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/current_day.dart';
import '../../l10n/app_localizations.dart';
import '../prayers/prayers_content.dart';
import 'novena_progress.dart';

/// Cartão da novena em andamento, na aba Hoje.
class NovenaCard extends ConsumerWidget {
  const NovenaCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final p = ref.watch(novenaProgressProvider);
    final novenas = ref.watch(novenasProvider).value;
    if (p == null || novenas == null) return const SizedBox.shrink();
    final n = novenas.where((x) => x.id == p.novenaId).firstOrNull;
    if (n == null) return const SizedBox.shrink();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.novenaCard(n.title, p.shownDay(ref.watch(currentDayProvider))),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                key: const ValueKey('novena-card-pray'),
                onPressed: () => context.go('/oracoes/novenas/${n.id}'),
                child: Text(l.novenaPray),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
