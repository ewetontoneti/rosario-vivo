import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../l10n/app_localizations.dart';
import 'church_mode.dart';
import 'rosary_session.dart';

class RosaryDoneScreen extends ConsumerWidget {
  const RosaryDoneScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final church = ref.watch(churchModeProvider);
    final base = Theme.of(context).textTheme;
    final text = church
        ? base.apply(
            bodyColor: ChurchColors.text,
            displayColor: ChurchColors.text,
          )
        : base;
    final n = ref.read(rosarySessionProvider.notifier);
    return Scaffold(
      backgroundColor: church ? ChurchColors.background : null,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 48),
            Text(l.rosaryDone, style: text.headlineMedium),
            const SizedBox(height: 16),
            Text(l.rosaryDoneText, style: text.titleLarge),
            const SizedBox(height: 40),
            FilledButton(
              onPressed: () {
                n.clear();
                context.go('/terco');
              },
              child: Text(l.backHome),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                n.restart();
                context.go('/terco/rezar');
              },
              child: Text(l.prayAgain),
            ),
          ],
        ),
      ),
    );
  }
}
