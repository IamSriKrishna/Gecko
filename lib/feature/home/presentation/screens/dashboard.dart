import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/common/app_image_key.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/glass_nav_bar.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_event.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_state.dart';
import 'package:gecko/feature/home/presentation/screens/home_screen.dart';
import 'package:material_ui/material_ui.dart';

class Dashboard extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DashboardBloc, DashboardState>(
      builder: (context, state) {
        return Scaffold(
          extendBody: true,
          backgroundColor: context.theme.scaffoldBackgroundColor,
          body: const HomeScreen(),
          bottomNavigationBar: GlassNavBar(
            height: 48.h,
            borderColor: Colors.black.withOpacity(0.1),
            currentIndex: state.index,
            selectedColor: context.theme.colorScheme.onPrimaryFixed,
            unselectedColor: context.theme.colorScheme.onPrimaryFixed,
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
        );
      },
    );
  }
}
