import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/content_error.dart';
import '../../core/clock.dart';
import '../../core/current_day.dart';
import '../../core/locale_choice.dart';
import '../../l10n/app_localizations.dart';
import '../offering/offer_throttle.dart';
import '../offering/offering_invite_card.dart';
import '../offering/special_days.dart';
import '../rosary/church_mode.dart';
import '../prayers/prayers_content.dart';
import 'novena_progress.dart';

/// Uma novena: começar, rezar o dia de hoje e marcar como rezado.
class NovenaScreen extends ConsumerStatefulWidget {
  const NovenaScreen({super.key, required this.id});
  final String id;

  @override
  ConsumerState<NovenaScreen> createState() => _NovenaScreenState();
}

class _NovenaScreenState extends ConsumerState<NovenaScreen> {
  bool _finished = false;

  Future<void> _start(
    Novena n,
    NovenaProgress? current,
    String? currentTitle,
  ) async {
    final l = AppLocalizations.of(context);
    if (current != null && current.novenaId != n.id) {
      final ok = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
          title: Text(l.novenaSwitchTitle),
          content: Text(l.novenaSwitchBody(currentTitle ?? '')),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(c, false),
              child: Text(l.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(c, true),
              child: Text(l.novenaSwitch),
            ),
          ],
        ),
      );
      if (ok != true) return;
    }
    ref.read(novenaProgressProvider.notifier).start(n.id);
  }

  Future<void> _confirmStop() async {
    final l = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text(l.novenaStopTitle),
        content: Text(l.novenaStopBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: Text(l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: Text(l.novenaStopConfirm),
          ),
        ],
      ),
    );
    if (ok == true) ref.read(novenaProgressProvider.notifier).stop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final all = ref.watch(novenasProvider);
    final book = ref.watch(prayerBookProvider).value;
    final progress = ref.watch(novenaProgressProvider);
    final today = ref.watch(currentDayProvider);
    final byId = {for (final n in all.value ?? const <Novena>[]) n.id: n};
    final n = byId[widget.id];
    if (n == null) {
      return Scaffold(
        appBar: AppBar(),
        body: all.hasError
            ? ContentError(onRetry: () => ref.invalidate(novenasProvider))
            : all.isLoading
            ? const SizedBox.shrink()
            : Padding(
                padding: const EdgeInsets.all(24),
                child: Text(l.novenaNotFound, style: text.bodyLarge),
              ),
      );
    }
    final mine = progress?.novenaId == n.id ? progress : null;

    Widget para(String s, {TextStyle? style}) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(s, style: style ?? text.bodyLarge),
    );

    final now = ref.read(clockProvider).now();
    final silent = isSilentDay(now);
    final children = <Widget>[];
    if (_finished) {
      children.addAll([
        para(l.novenaDone, style: text.headlineSmall),
        if (!ref.watch(churchModeProvider) && !silent)
          OfferingInviteCard(
            title: specialOfferMessage(
              now,
              l,
              firstSeen: ref.read(offerThrottleProvider).firstSeenAt,
              country: ref.read(calendarCountryProvider),
              novenaEnd: l.offeringInviteNovena,
            ),
          ),
      ]);
    } else if (mine == null) {
      children.addAll([
        para(n.opening),
        const SizedBox(height: 8),
        FilledButton(
          onPressed: () => _start(
            n,
            progress,
            progress == null ? null : byId[progress.novenaId]?.title,
          ),
          child: Text(l.novenaStart),
        ),
      ]);
    } else {
      final prayedToday = mine.prayedOn(today);
      final shown = mine.shownDay(today);
      final day = n.days[shown - 1];
      children.addAll([
        para(l.novenaDayOf(shown), style: text.headlineSmall),
        para(l.novenaOpening, style: text.titleMedium),
        para(n.opening),
        para(day.theme, style: text.titleLarge),
        for (final s in day.text.split('\n')) para(s),
        para(l.novenaClosingPrayer, style: text.titleMedium),
        para(n.closingPrayer),
        for (final id in n.closing)
          if (book?.byId[id] case final p?) ...[
            para(p.title, style: text.titleMedium),
            para(p.text),
          ],
        const SizedBox(height: 8),
        if (prayedToday)
          FilledButton(onPressed: null, child: Text(l.novenaPrayedToday))
        else
          FilledButton(
            onPressed: () {
              final done = ref
                  .read(novenaProgressProvider.notifier)
                  .markDone(today);
              if (done) setState(() => _finished = true);
            },
            child: Text(l.novenaPrayedDay(mine.nextDay)),
          ),
        TextButton(onPressed: _confirmStop, child: Text(l.novenaStop)),
      ]);
    }
    return Scaffold(
      appBar: AppBar(title: Text(n.title)),
      body: ListView(padding: const EdgeInsets.all(20), children: children),
    );
  }
}
