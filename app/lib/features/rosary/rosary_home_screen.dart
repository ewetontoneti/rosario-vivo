import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/content_error.dart';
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
    final contentAsync = ref.watch(rosaryContentProvider);
    final content = contentAsync.value;
    final today = ref.watch(mysteryOfDayProvider);
    final session = ref.watch(rosarySessionProvider);
    final text = Theme.of(context).textTheme;
    void start(RosaryKind kind, MysterySet set) =>
        startRosary(context, ref, kind, set);

    return Scaffold(
      appBar: AppBar(title: Text(l.tabRosary)),
      body: content == null
          ? contentAsync.hasError
                ? ContentError(
                    onRetry: () => ref.invalidate(rosaryContentProvider),
                  )
                : const Center(child: CircularProgressIndicator())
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

/// Abre a oração de [kind]/[set]. Se já há um terço em andamento: o mesmo
/// terço só continua; outro terço pergunta antes de apagar o lugar.
Future<void> startRosary(
  BuildContext context,
  WidgetRef ref,
  RosaryKind kind,
  MysterySet set,
) async {
  final s = ref.read(rosarySessionProvider);
  final inProgress = s != null && !s.finished && s.index > 0;
  if (inProgress) {
    final same = s.kind == kind && (kind != RosaryKind.terco || s.set == set);
    if (!same) {
      final l = AppLocalizations.of(context);
      final ok = await _confirm(
        context,
        title: l.rosaryOtherTitle,
        body: l.rosaryOtherBody,
        confirm: l.rosaryOtherConfirm,
      );
      if (!ok || !context.mounted) return;
      ref.read(rosarySessionProvider.notifier).start(kind, set);
    }
  } else {
    ref.read(rosarySessionProvider.notifier).start(kind, set);
  }
  if (context.mounted) context.go('/terco/rezar');
}

Future<bool> _confirm(
  BuildContext context, {
  required String title,
  required String body,
  required String confirm,
}) async {
  final l = AppLocalizations.of(context);
  final r = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(title),
      content: Text(body),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(c, false),
          child: Text(l.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(c, true),
          child: Text(confirm),
        ),
      ],
    ),
  );
  return r ?? false;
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
              onPressed: () async {
                final ok = await _confirm(
                  context,
                  title: l.rosaryRestartTitle,
                  body: l.rosaryRestartBody,
                  confirm: l.rosaryRestart,
                );
                if (!ok || !context.mounted) return;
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
