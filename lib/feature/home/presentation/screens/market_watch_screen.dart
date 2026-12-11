import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/market_watch_controller.dart';
import 'package:gecko/core/widgets/custom_appbar.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_state.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:gecko/feature/home/presentation/widgets/market_watch/market_watch_category_section.dart';
import 'package:gecko/feature/home/presentation/widgets/market_watch/market_watch_screen_skeleton.dart';
import 'package:material_ui/material_ui.dart';

class MarketWatchScreen extends StatelessWidget {
  final List<HomeMarketWatchCategory>? categories;

  const MarketWatchScreen({super.key, this.categories});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MarketWatchBloc, MarketWatchState>(
      builder: (context, state) {
        final controller = MarketWatchController(
          categories: categories ?? MarketWatchController.homeCategories(state),
        );
        final visibleCategories = controller.visibleCategories(state);

        return Scaffold(
          body: SafeArea(
            bottom: false,
            child: CustomScrollView(
              slivers: [
                const CustomAppbar(title: 'Market watch'),
                ...switch (state.status) {
                  MarketWatchStatus.initial || MarketWatchStatus.loading => [
                    const SliverToBoxAdapter(
                      child: MarketWatchScreenSkeleton(),
                    ),
                  ],
                  MarketWatchStatus.failure => [
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.all(24.w),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                state.errorMessage ??
                                    'Unable to load market data.',
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 12.h),
                              TextButton(
                                onPressed: () =>
                                    MarketWatchController.retry(context),
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                  MarketWatchStatus.success => [
                    for (final category in visibleCategories)
                      MarketWatchCategorySection(
                        category: category,
                        onCoinTap: (coin) =>
                            controller.openCoinDetails(context, coin),
                      ),
                  ],
                },
                SliverToBoxAdapter(child: SizedBox(height: 24.h)),
              ],
            ),
          ),
        );
      },
    );
  }
}
