import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/widgets/custom_appbar.dart';
import 'package:gecko/core/widgets/widget_space.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_state.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_event.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_state.dart';
import 'package:gecko/feature/home/presentation/widgets/home_market_watch_widget.dart';
import 'package:gecko/feature/home/presentation/widgets/home_options.dart';
import 'package:gecko/feature/home/presentation/widgets/home_wallet_card.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: RefreshIndicator(
        onRefresh: () => _refreshMarketWatch(context),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            const CustomAppbar(isSubTitle: true, showTourTargets: true),
            BlocBuilder<DashboardBloc, DashboardState>(
              builder: (context, state) =>
                  HomeWalletCard(amount: state.balance),
            ),
            WidgetSpace(isSliver: true, height: 18.h),
            HomeOptions(),
            const HomeMarketWatchWidget(),
            SliverToBoxAdapter(child: SizedBox(height: 100.h)),
          ],
        ),
      ),
    );
  }

  Future<void> _refreshMarketWatch(BuildContext context) async {
    final bloc = context.read<MarketWatchBloc>();
    final completedLoad = bloc.stream.firstWhere(
      (state) =>
          state.status == MarketWatchStatus.success ||
          state.status == MarketWatchStatus.failure,
    );
    bloc.add(const LoadMarketWatchCoins());
    await completedLoad;
  }
}
