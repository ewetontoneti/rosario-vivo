import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/brightness_port.dart';
import '../../core/clock.dart';
import '../../core/current_day.dart';
import '../../core/locale_choice.dart';
import '../../l10n/app_localizations.dart';
import '../life_plan/prayer_log.dart';
import '../offering/milestones.dart';
import '../offering/offer_throttle.dart';
import '../offering/offering_invite_card.dart';
import '../offering/review_prompt.dart';
import '../offering/special_days.dart';
import 'church_mode.dart';
import 'rosary_mode.dart';
import 'rosary_script.dart';
import 'rosary_session.dart';

class RosaryDoneScreen extends ConsumerStatefulWidget {
  const RosaryDoneScreen({super.key});

  @override
  ConsumerState<RosaryDoneScreen> createState() => _RosaryDoneScreenState();
}

class _RosaryDoneScreenState extends ConsumerState<RosaryDoneScreen> {
  late final Dimmer _dimmer;
  bool _held = false;

  /// Conquista nova a comemorar aqui (null: nenhuma).
  Milestone? _milestone;

  /// O cartão de convite vai aparecer neste fim de terço?
  bool _showInvite = false;
  DateTime? _firstSeen;
  bool _full = false;

  @override
  void initState() {
    super.initState();
    _dimmer = ref.read(dimmerProvider);
    // No modo igreja e no dormir o brilho continua baixo até sair daqui.
    if (_dark) {
      _dimmer.hold();
      _held = true;
    }
    _decideExtras();
    // Registra o terço de hoje (o registro é de todos; ver é com o Plano de Vida).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref
          .read(prayerLogProvider.notifier)
          .log(ref.read(currentDayProvider), PrayerKind.terco);
    });
  }

  /// Decide, uma vez, o que o fim do terço mostra além do registro: conquista,
  /// convite e pedido de avaliação. Nada disso no modo igreja/dormir nem em
  /// dia de silêncio; conquista e convite nunca juntos.
  void _decideExtras() {
    final now = ref.read(clockProvider).now();
    final quiet = _dark || isSilentDay(now);
    final throttle = ref.read(offerThrottleProvider);
    if (!quiet) {
      final today = <String, Set<PrayerKind>>{...ref.read(prayerLogProvider)};
      final key = ref.read(currentDayProvider);
      today[key] = {...?today[key], PrayerKind.terco};
      final store = ref.read(milestoneStoreProvider);
      _milestone = newMilestone(today, store.shown());
      if (_milestone != null) {
        final earned = earnedMilestones(today);
        WidgetsBinding.instance.addPostFrameCallback(
          (_) => store.markShown(earned),
        );
      }
      final canInvite = throttle.canShowPassive();
      _showInvite = canInvite && _milestone == null;
      _firstSeen = throttle.firstSeenAt;
      _full =
          ref.read(rosarySessionProvider)?.kind == RosaryKind.rosarioCompleto;
    }
    final allowReview = !quiet && !_showInvite && !throttle.shownToday();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(reviewPromptProvider).rosaryDone(allowed: allowReview);
    });
  }

  bool get _dark =>
      ref.read(churchModeProvider) ||
      ref.read(rosaryModeProvider) == RosaryMode.dormir;

  @override
  void dispose() {
    if (_held) _dimmer.release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final church =
        ref.watch(churchModeProvider) ||
        ref.watch(rosaryModeProvider) == RosaryMode.dormir;
    final base = Theme.of(context).textTheme;
    final text = church
        ? base.apply(
            bodyColor: ChurchColors.text,
            displayColor: ChurchColors.text,
          )
        : base;
    final n = ref.read(rosarySessionProvider.notifier);
    final silent = isSilentDay(ref.read(clockProvider).now());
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
            if (!church && !silent) ...[
              if (_milestone != null) _MilestoneCard(_milestone!),
              if (_showInvite)
                OfferingInviteCard(
                  title:
                      specialOfferMessage(
                        ref.read(clockProvider).now(),
                        l,
                        firstSeen: _firstSeen,
                        country: ref.read(calendarCountryProvider),
                      ) ??
                      (_full ? l.offeringInviteFullRosary : null),
                ),
              const SizedBox(height: 8),
              TextButton(
                style: TextButton.styleFrom(minimumSize: const Size(96, 56)),
                onPressed: () => context.go('/ofertar'),
                child: Text(l.offeringLink),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Parabéns por uma conquista (aparece uma única vez).
class _MilestoneCard extends StatelessWidget {
  const _MilestoneCard(this.milestone);
  final Milestone milestone;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final text = switch (milestone) {
      Milestone.days7 => l.milestoneDays7,
      Milestone.days30 => l.milestoneDays30,
      Milestone.rosaries100 => l.milestoneRosaries100,
    };
    return Padding(
      key: const ValueKey('milestone-card'),
      padding: const EdgeInsets.only(top: 24),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(text, style: Theme.of(context).textTheme.titleMedium),
        ),
      ),
    );
  }
}
