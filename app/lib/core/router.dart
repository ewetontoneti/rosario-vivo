import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/life_plan/life_plan_screen.dart';
import '../features/me/me_screen.dart';
import '../features/novenas/novena_screen.dart';
import '../features/novenas/novenas_screen.dart';
import '../features/prayers/prayer_view_screen.dart';
import '../features/reminders/reminders_screen.dart';
import '../features/prayers/prayers_screen.dart';
import '../features/rosary/prayer_screen.dart';
import '../features/rosary/rosary_done_screen.dart';
import '../features/rosary/rosary_home_screen.dart';
import '../features/rosary/rosary_options_screen.dart';
import '../features/shell/home_shell.dart';
import '../features/supporter/supporter_gate.dart';
import '../features/supporter/supporter_screen.dart';
import '../features/supporter/tip_screen.dart';
import '../features/liturgy/day_screen.dart';
import '../features/liturgy/month_screen.dart';
import '../features/today/today_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  // Telas do terço cobrem a barra de baixo (ficam no navegador de cima).
  final rootKey = GlobalKey<NavigatorState>();
  final router = GoRouter(
    navigatorKey: rootKey,
    initialLocation: '/hoje',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => HomeShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/hoje',
                builder: (_, _) => const TodayScreen(),
                routes: [
                  GoRoute(
                    path: 'dia/:data',
                    builder: (_, s) =>
                        DayScreen(dayKey: s.pathParameters['data']!),
                  ),
                  GoRoute(
                    path: 'mes/:mes',
                    builder: (_, s) =>
                        MonthScreen(month: s.pathParameters['mes']!),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/terco',
                builder: (_, _) => const RosaryHomeScreen(),
                routes: [
                  GoRoute(
                    path: 'rezar',
                    parentNavigatorKey: rootKey,
                    builder: (_, _) => const PrayerScreen(),
                  ),
                  GoRoute(
                    path: 'concluido',
                    parentNavigatorKey: rootKey,
                    builder: (_, _) => const RosaryDoneScreen(),
                  ),
                  GoRoute(
                    path: 'ajustes',
                    builder: (_, _) => const RosaryOptionsScreen(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/oracoes',
                builder: (_, _) => const PrayersScreen(),
                routes: [
                  GoRoute(
                    path: 'novenas',
                    builder: (_, _) => const NovenasScreen(),
                    routes: [
                      GoRoute(
                        path: ':id',
                        builder: (_, s) =>
                            NovenaScreen(id: s.pathParameters['id']!),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'oracao/:id',
                    builder: (_, s) =>
                        PrayerViewScreen(id: s.pathParameters['id']!),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/eu',
                builder: (_, _) => const MeScreen(),
                routes: [
                  GoRoute(
                    path: 'lembretes',
                    builder: (_, _) => const RemindersScreen(),
                  ),
                  GoRoute(
                    path: 'apoiador',
                    builder: (_, s) => SupporterScreen(
                      extra: supporterExtraFromName(
                        s.uri.queryParameters['extra'],
                      ),
                    ),
                  ),
                  GoRoute(path: 'oferta', builder: (_, _) => const TipScreen()),
                  GoRoute(
                    path: 'plano-de-vida',
                    builder: (_, _) => const LifePlanScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
