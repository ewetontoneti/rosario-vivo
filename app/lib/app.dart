import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:timezone/timezone.dart' as tz;

import 'core/clock.dart';
import 'core/current_day.dart';
import 'core/router.dart';
import 'core/theme/rv_theme.dart';
import 'features/me/display_settings.dart';
import 'features/novenas/novena_progress.dart';
import 'features/reminders/notifier_port.dart';
import 'features/reminders/reminder_settings.dart';
import 'features/reminders/reminder_sync.dart';
import 'features/rosary/rosary_session.dart';
import 'features/supporter/supporter.dart';
import 'features/supporter/supporter_providers.dart';
import 'features/supporter/trial_reminder.dart';
import 'l10n/app_localizations.dart';

class RosarioVivoApp extends ConsumerStatefulWidget {
  const RosarioVivoApp({super.key});

  @override
  ConsumerState<RosarioVivoApp> createState() => _RosarioVivoAppState();
}

class _RosarioVivoAppState extends ConsumerState<RosarioVivoApp> {
  // Ao voltar do segundo plano, confere se o dia (ou o fuso) mudou.
  late final _lifecycle = AppLifecycleListener(
    onResume: () {
      ref.read(currentDayProvider.notifier).refresh();
      unawaited(ref.read(reminderSyncProvider).checkTimezone());
    },
  );
  StreamSubscription<String>? _taps;

  @override
  void initState() {
    super.initState();
    _lifecycle;
    // Reagenda os lembretes quando muda o dia, um ajuste ou a novena.
    void sync() => unawaited(ref.read(reminderSyncProvider).run());
    ref
      ..listenManual(currentDayProvider, (_, _) => sync())
      ..listenManual(reminderSettingsProvider, (_, _) => sync())
      ..listenManual(novenaProgressProvider, (_, _) => sync());
    sync();
    // Aviso do fim do teste grátis acompanha a situação do Apoiador.
    Future<void> trial(Supporter s) async {
      try {
        await syncTrialReminder(
          ref.read(notifierProvider),
          s,
          tz.TZDateTime.from(ref.read(clockProvider).now(), tz.local),
        );
      } catch (e) {
        // Melhor-esforço, como os lembretes: tenta de novo na próxima mudança.
        debugPrint('Aviso do teste: $e');
      }
    }

    ref.listenManual(supporterProvider, (_, s) => unawaited(trial(s)));
    unawaited(trial(ref.read(supporterProvider)));
    // Toque num lembrete abre a tela dele.
    final port = ref.read(notifierProvider);
    _taps = port.taps.listen(_open);
    unawaited(
      port.launchRoute().then((r) {
        if (r != null) _open(r);
      }),
    );
  }

  void _open(String route) {
    if (mounted) ref.read(routerProvider).go(route);
  }

  @override
  void dispose() {
    _taps?.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final display = ref.watch(displaySettingsProvider);
    // A cor escolhida só vale para quem apoia; vencido volta ao azul-manto
    // (a escolha fica guardada).
    final accent = ref.watch(isSupporterProvider)
        ? display.accent
        : AccentChoice.manto;
    // Fim do terço (por toque ou pela voz, com a tela de oração aberta ou
    // não): mostra a tela de concluído.
    ref.listen(rosarySessionProvider, (prev, next) {
      if (next != null && next.finished && prev?.finished != true) {
        ref.read(routerProvider).go('/terco/concluido');
      }
    });
    return MaterialApp.router(
      onGenerateTitle: (c) => AppLocalizations.of(c).appTitle,
      debugShowCheckedModeBanner: false,
      locale: const Locale('pt'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: rvTheme(display.theme, accent: accent),
      // A letra escolhida vale no app inteiro.
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(display.textScale)),
        child: child!,
      ),
      routerConfig: ref.watch(routerProvider),
    );
  }
}
