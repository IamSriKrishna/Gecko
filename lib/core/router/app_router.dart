import 'package:gecko/core/functions/custom_transition.dart';
import 'package:gecko/core/router/route_key.dart';
import 'package:gecko/feature/home/presentation/screens/add_money_screen.dart';
import 'package:gecko/feature/home/presentation/screens/coin_detail_screen.dart';
import 'package:gecko/feature/home/presentation/screens/send_crypto_screen.dart';
import 'package:gecko/feature/home/presentation/screens/swap_coin_screen.dart';
import 'package:gecko/feature/home/presentation/screens/dashboard_init.dart';
import 'package:gecko/feature/home/presentation/screens/market_watch_screen.dart';
import 'package:gecko/feature/home/presentation/screens/notifications_screen.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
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
      GoRoute(
        path: '/${RouteKey.marketWatch}',
        name: RouteKey.marketWatch,
        pageBuilder: (context, state) {
          final extra = state.extra;
          return customTransition(
            state: state,
            child: MarketWatchScreen(
              categories: extra is List<HomeMarketWatchCategory> ? extra : null,
            ),
          );
        },
      ),
      GoRoute(
        path: '/${RouteKey.coinDetails}',
        name: RouteKey.coinDetails,
        pageBuilder: (context, state) {
          final coin = state.extra;
          if (coin is! HomeMarketWatchCoin) {
            throw FlutterError(
              'The coin details route requires a HomeMarketWatchCoin.',
            );
          }
          return customTransition(
            state: state,
            child: CoinDetailScreen(coin: coin),
          );
        },
      ),
      GoRoute(
        path: '/${RouteKey.addMoney}',
        name: RouteKey.addMoney,
        pageBuilder: (context, state) {
          return customTransition(state: state, child: const AddMoneyScreen());
        },
      ),
      GoRoute(
        path: '/${RouteKey.sendCrypto}',
        name: RouteKey.sendCrypto,
        pageBuilder: (context, state) {
          return customTransition(
            state: state,
            child: const SendCryptoScreen(),
          );
        },
      ),
      GoRoute(
        path: '/${RouteKey.swapCoin}',
        name: RouteKey.swapCoin,
        pageBuilder: (context, state) {
          return customTransition(state: state, child: const SwapCoinScreen());
        },
      ),
      GoRoute(
        path: '/${RouteKey.notifications}',
        name: RouteKey.notifications,
        pageBuilder: (context, state) {
          return customTransition(
            state: state,
            child: const NotificationsScreen(),
          );
        },
      ),
    ],
  );
}
