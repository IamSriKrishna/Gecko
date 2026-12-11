import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/bloc/display_currency_bloc.dart';
import 'package:gecko/core/bloc/display_currency_event.dart';
import 'package:gecko/core/bloc/theme_bloc.dart';
import 'package:gecko/core/bloc/theme_state.dart';
import 'package:gecko/core/di/injection_container.dart';
import 'package:gecko/core/router/app_router.dart';
import 'package:gecko/core/theme/dark_theme.dart';
import 'package:gecko/core/theme/light_theme.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_event.dart';
import 'package:gecko/feature/market/presentation/bloc/market_overview_bloc.dart';
import 'package:gecko/feature/market/presentation/bloc/market_overview_event.dart';
import 'package:hint_kit/hint_kit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return BlocBuilder<ThemeBloc, ThemeState>(
          builder: (context, state) {
            final preferences = sl<SharedPreferences>();
            return MultiBlocProvider(
              providers: [
                BlocProvider(create: (_) => sl<DashboardBloc>()),
                BlocProvider(
                  create: (_) =>
                      sl<DisplayCurrencyBloc>()
                        ..add(const LoadDisplayCurrency()),
                ),
                BlocProvider(
                  create: (_) =>
                      sl<MarketWatchBloc>()..add(const LoadMarketWatchCoins()),
                ),
                BlocProvider(
                  create: (_) =>
                      sl<MarketOverviewBloc>()..add(const LoadMarketOverview()),
                ),
              ],
              child: TourScope(
                storage: CallbackTourStorage(
                  isCompleted: (tour) async =>
                      preferences.getBool('tour.$tour') ?? false,
                  setCompleted: (tour, completed) async {
                    if (completed) {
                      await preferences.setBool('tour.$tour', true);
                    } else {
                      await preferences.remove('tour.$tour');
                    }
                  },
                  lastIndex: (tour) async =>
                      preferences.getInt('tour.$tour.index'),
                  saveIndex: (tour, index) async {
                    if (index == null) {
                      await preferences.remove('tour.$tour.index');
                    } else {
                      await preferences.setInt('tour.$tour.index', index);
                    }
                  },
                ),
                tourLengths: const {'onboarding': 6},
                child: MaterialApp.router(
                  debugShowCheckedModeBanner: false,
                  title: 'Xitra',
                  theme: LightTheme.theme,
                  darkTheme: DarkTheme.theme,
                  themeMode: state.themeMode,
                  routerConfig: AppRouter.router,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
