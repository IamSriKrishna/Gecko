import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/common/app_image_key.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/glass_nav_bar.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_event.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_state.dart';
import 'package:gecko/feature/home/presentation/screens/home_screen.dart';
import 'package:gecko/feature/explore/presentation/screens/explore_screen.dart';
import 'package:gecko/feature/market/presentation/screens/market_screen.dart';
import 'package:gecko/feature/wallet/presentation/screens/wallet_screen.dart';
import 'package:material_ui/material_ui.dart';

class Dashboard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: context.theme.scaffoldBackgroundColor,
          body: Stack(
            fit: StackFit.expand,
            children: [
              switch (state.index) {
                1 => const MarketScreen(),
                2 => const WalletScreen(),
                3 => const ExploreScreen(),
                _ => const HomeScreen(),
              },
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: GlassNavBar(
                  height: 48.h,
                  tint: context.theme.brightness == Brightness.dark
                      ? Colors.white.withValues(alpha: 0.08)
                      : Colors.white.withValues(alpha: 0.58),
                  borderColor: context.color.onPrimary.withValues(alpha: 0.12),
                  currentIndex: state.index,
                  selectedColor: context.color.tertiary,
                  unselectedColor: context.color.onSecondary,
                  onTap: (index) {
                    context.read<DashboardBloc>().add(
                      UpdateDashboardIndex(index: index),
                    );
                  },
                  items: [
                    GlassNavItem(iconPath: AppImageKey.home, iconSize: 14.h),
                    GlassNavItem(iconPath: AppImageKey.market, iconSize: 14.h),
                    GlassNavItem(iconPath: AppImageKey.wallet, iconSize: 14.h),
                    GlassNavItem(iconPath: AppImageKey.explore, iconSize: 14.h),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
