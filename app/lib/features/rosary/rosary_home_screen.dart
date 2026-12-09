import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';
import 'rosary_content.dart';
import 'rosary_script.dart';
import 'rosary_session.dart';
import 'step_label.dart';

/// Aba Terço: continuar, terço de hoje e outros terços.
class RosaryHomeScreen extends ConsumerWidget {
  const RosaryHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final content = ref.watch(rosaryContentProvider).value;
    final today = ref.watch(mysteryOfDayProvider);
    final session = ref.watch(rosarySessionProvider);
    final n = ref.read(rosarySessionProvider.notifier);
    final text = Theme.of(context).textTheme;
    void start(RosaryKind kind, MysterySet set) {
      n.start(kind, set);
      context.go('/terco/rezar');
    }

    return Scaffold(
      appBar: AppBar(title: Text(l.tabRosary)),
      body: content == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (session != null && !session.finished)
                  ContinueRosaryCard(session: session),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l.rosaryToday, style: text.titleMedium),
                        const SizedBox(height: 4),
                        Text(
                          content.setTitle(today),
                          style: text.headlineSmall,
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: () => start(RosaryKind.terco, today),
                            child: Text(l.rosaryPray),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(l.rosaryOthers, style: text.titleMedium),
                for (final s in MysterySet.values)
                  ListTile(
                    title: Text(content.setTitle(s)),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => start(RosaryKind.terco, s),
                  ),
                ListTile(
                  title: Text(l.rosaryFull),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => start(RosaryKind.rosarioCompleto, today),
                ),
                ListTile(
                  title: Text(l.rosaryMercy),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => start(RosaryKind.misericordia, today),
                ),
              ],
            ),
    );
  }
}

/// Cartão "Continuar o terço" (também usado na aba Hoje).
class ContinueRosaryCard extends ConsumerWidget {
  const ContinueRosaryCard({super.key, required this.session});
  final RosarySession session;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final label = stepLabel(session.current!, l);
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.play_circle_outline),
            title: Text(l.rosaryContinue),
            subtitle: label.isEmpty ? null : Text(label),
            onTap: () => context.go('/terco/rezar'),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                ref.read(rosarySessionProvider.notifier).restart();
                context.go('/terco/rezar');
              },
              child: Text(l.rosaryRestart),
            ),
          ),
        ],
      ),
    );
  }
}
