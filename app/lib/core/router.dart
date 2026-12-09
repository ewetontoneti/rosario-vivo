import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/me/me_screen.dart';
import '../features/prayers/prayers_screen.dart';
import '../features/rosary/rosary_home_screen.dart';
import '../features/rosary/rosary_options_screen.dart';
import '../features/shell/home_shell.dart';
import '../features/today/today_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: '/hoje',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => HomeShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/hoje', builder: (_, _) => const TodayScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/terco',
                builder: (_, _) => const RosaryHomeScreen(),
                routes: [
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
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [GoRoute(path: '/eu', builder: (_, _) => const MeScreen())],
          ),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
