import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/current_day.dart';
import 'core/router.dart';
import 'core/theme/rv_theme.dart';
import 'features/me/display_settings.dart';
import 'features/rosary/rosary_session.dart';
import 'l10n/app_localizations.dart';

class RosarioVivoApp extends ConsumerStatefulWidget {
  const RosarioVivoApp({super.key});

  @override
  ConsumerState<RosarioVivoApp> createState() => _RosarioVivoAppState();
}

class _RosarioVivoAppState extends ConsumerState<RosarioVivoApp> {
  // Ao voltar do segundo plano, confere se o dia virou.
  late final _lifecycle = AppLifecycleListener(
    onResume: () => ref.read(currentDayProvider.notifier).refresh(),
  );

  @override
  void initState() {
    super.initState();
    _lifecycle;
  }

  @override
  void dispose() {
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
      locale: const Locale('pt'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: rvTheme(display.theme),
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
