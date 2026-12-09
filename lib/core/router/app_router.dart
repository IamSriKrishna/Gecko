import 'package:gecko/core/functions/custom_transition.dart';
import 'package:gecko/core/router/route_key.dart';
import 'package:gecko/feature/home/presentation/screens/dashboard_init.dart';
import 'package:gecko/feature/onboard/presentation/screens/on_board_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: RouteKey.onboard,
        pageBuilder: (context, state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: const OnBoardScreen(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
          );
        },
      ),
      GoRoute(
        path: '/${RouteKey.dashboard}',
        name: RouteKey.dashboard,
        pageBuilder: (context, state) {
          return customTransition(state: state, child: DashboardInit());
        },
      ),
    ],
  );
}
