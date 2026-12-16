import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/current_day.dart';
import 'core/locale_choice.dart';
import 'core/router.dart';
import 'core/theme/rv_theme.dart';
import 'features/home_widget/widget_sync.dart';
import 'features/me/display_settings.dart';
import 'features/novenas/novena_progress.dart';
import 'features/reminders/notification_permission.dart';
import 'features/reminders/notifier_port.dart';
import 'features/reminders/reminder_settings.dart';
import 'features/reminders/reminder_sync.dart';
import 'features/rosary/rosary_session.dart';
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
      // A pessoa pode ter tirado (ou devolvido) a permissão de avisos.
      unawaited(ref.read(notificationPermissionProvider.notifier).refresh());
    },
  );
  StreamSubscription<String>? _taps;
  StreamSubscription<Uri?>? _widgetClicks;

  @override
  void initState() {
    super.initState();
    _lifecycle;
    // Reagenda os lembretes quando muda o dia, um ajuste ou a novena.
    void sync() => unawaited(ref.read(reminderSyncProvider).run());
    ref
      ..listenManual(currentDayProvider, (_, _) => sync())
      ..listenManual(reminderSettingsProvider, (_, _) => sync())
      ..listenManual(novenaProgressProvider, (_, _) => sync())
      // Trocou o idioma: os títulos dos avisos mudam de língua.
      ..listenManual(appLanguageProvider, (_, _) => sync())
      // Permissão de avisos devolvida: agenda de novo.
      ..listenManual(notificationPermissionProvider, (before, now) {
        if (now == true && before == false) sync();
      });
    sync();
    // Atalho do terço na tela inicial (Android): grava os dias ao abrir e
    // quando o dia muda; o toque nele abre o terço.
    void syncWidget() => unawaited(ref.read(widgetSyncProvider).run());
    ref
      ..listenManual(currentDayProvider, (_, _) => syncWidget())
      // Depois de a troca chegar aos textos do terço.
      ..listenManual(
        appLanguageProvider,
        (_, _) => Future.microtask(syncWidget),
      );
    syncWidget();
    final widget = ref.read(homeWidgetPortProvider);
    _widgetClicks = widget.clicks.listen(_openFromWidget);
    unawaited(
      widget.initialLaunch().then(_openFromWidget).catchError((Object _) {}),
    );
    // Toque num lembrete abre a tela dele.
    final port = ref.read(notifierProvider);
    // Aviso do teste antigo (Plano 5): some do aparelho de quem já o tinha.
    unawaited(port.cancel(3900).catchError((Object _) {}));
    _taps = port.taps.listen(_open);
    unawaited(
      port.launchRoute().then((r) {
        if (r != null) _open(r);
      }),
    );
  }

  void _openFromWidget(Uri? uri) {
    if (uri != null && uri.scheme == 'rosariovivo' && uri.host == 'terco') {
      _open('/terco');
    }
  }

  void _open(String route) {
    if (mounted) ref.read(routerProvider).go(route);
  }

  @override
  void dispose() {
    _taps?.cancel();
    _widgetClicks?.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final display = ref.watch(displaySettingsProvider);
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
      locale: Locale(ref.watch(appLanguageProvider).name),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: rvTheme(display.theme, accent: display.accent),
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
