import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/brightness_port.dart';
import '../../l10n/app_localizations.dart';
import '../../core/current_day.dart';
import '../life_plan/prayer_log.dart';
import '../../core/clock.dart';
import '../offering/offering_invite_card.dart';
import '../offering/special_days.dart';
import 'church_mode.dart';
import 'rosary_mode.dart';
import 'rosary_session.dart';

class RosaryDoneScreen extends ConsumerStatefulWidget {
  const RosaryDoneScreen({super.key});

  @override
  ConsumerState<RosaryDoneScreen> createState() => _RosaryDoneScreenState();
}

class _RosaryDoneScreenState extends ConsumerState<RosaryDoneScreen> {
  late final Dimmer _dimmer;
  bool _held = false;

  @override
  void initState() {
    super.initState();
    _dimmer = ref.read(dimmerProvider);
    // No modo igreja e no dormir o brilho continua baixo até sair daqui.
    if (_dark) {
      _dimmer.hold();
      _held = true;
    }
    // Registra o terço de hoje (o registro é de todos; ver é com o Plano de Vida).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref
          .read(prayerLogProvider.notifier)
          .log(ref.read(currentDayProvider), PrayerKind.terco);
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
            if (!church) ...[
              OfferingInviteCard(
                title: specialOfferMessage(ref.read(clockProvider).now(), l),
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
