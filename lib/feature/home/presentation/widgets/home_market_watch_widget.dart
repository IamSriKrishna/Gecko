import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/market_watch_controller.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_state.dart';
import 'package:gecko/feature/home/presentation/widgets/market_watch/home_market_watch_coin_row.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:gecko/feature/home/presentation/widgets/market_watch/market_watch_skeleton.dart';
import 'package:gecko/feature/home/presentation/widgets/market_watch/market_watch_tab.dart';
import 'package:material_ui/material_ui.dart';

export 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
export 'package:gecko/feature/home/presentation/data/home_market_watch_sample_data.dart'
    show defaultHomeMarketWatchCategories;

class HomeMarketWatchWidget extends StatelessWidget {
  final VoidCallback? onViewAll;

  const HomeMarketWatchWidget({super.key, this.onViewAll});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MarketWatchBloc, MarketWatchState>(
      builder: (context, state) {
        final categories = MarketWatchController.homeCategories(state);
        final selectedIndex = MarketWatchController.selectedHomeCategoryIndex(
          state,
          categories.length,
        );
        final selectedCategory = categories[selectedIndex];

        return SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(20.w, 28.h, 20.w, 24.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context, categories, state),
                SizedBox(height: 8.h),
                _buildCategoryTabs(context, categories, selectedIndex),
                SizedBox(height: 8.h),
                _buildSelectedContent(context, state, selectedCategory),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSelectedContent(
    BuildContext context,
    MarketWatchState state,
    HomeMarketWatchCategory category,
  ) {
    return switch (state.status) {
      MarketWatchStatus.initial ||
      MarketWatchStatus.loading => _buildLoading(context),
      MarketWatchStatus.failure => _buildFailure(
        context,
        state.errorMessage ?? 'Unable to load market data. Please retry.',
      ),
      MarketWatchStatus.success =>
        category.coins.isEmpty
            ? _buildEmptyState(context, category.title)
            : _buildCoinList(
                context,
                HomeMarketWatchCategory(
                  title: category.title,
                  coins: category.coins.take(10).toList(),
                ),
              ),
    };
  }

  Widget _buildHeader(
    BuildContext context,
    List<HomeMarketWatchCategory> categories,
    MarketWatchState state,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Market watch',
          style: context.textStyles.titleLarge?.copyWith(
            color: context.color.onPrimary,
            fontSize: 20.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (categories.isNotEmpty)
          InkWell(
            onTap:
                onViewAll ??
                () => MarketWatchController.openAllCoins(context, state),
            borderRadius: BorderRadius.circular(8.r),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 4.h),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'View all',
                    style: context.textStyles.labelMedium?.copyWith(
                      color: context.color.tertiary,
                      fontSize: 12.sp,
                    ),
                  ),
                  Icon(
                    Icons.north_east,
                    color: context.color.tertiary,
                    size: 12.r,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildLoading(BuildContext context) {
    return const MarketWatchSkeleton();
  }

  Widget _buildFailure(BuildContext context, String message) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 18.h),
      child: Row(
        children: [
          Expanded(
            child: Text(
              message,
              style: context.textStyles.bodySmall?.copyWith(
                color: context.color.onSecondary,
                fontSize: 12.sp,
              ),
            ),
          ),
          TextButton(
            onPressed: () => MarketWatchController.retry(context),
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryTabs(
    BuildContext context,
    List<HomeMarketWatchCategory> categories,
    int selectedIndex,
  ) {
    return Row(
      children: [
        for (var index = 0; index < categories.length; index++)
          Padding(
            padding: EdgeInsets.only(
              right: index == categories.length - 1 ? 0 : 20.w,
            ),
            child: MarketWatchTab(
              title: categories[index].title,
              isSelected: index == selectedIndex,
              onTap: () => MarketWatchController.selectCategory(context, index),
            ),
          ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context, String categoryTitle) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      child: Center(
        child: Text(
          MarketWatchController.emptyCategoryMessage(categoryTitle),
          style: context.textStyles.bodyMedium?.copyWith(
            color: context.color.onSecondary,
            fontSize: 13.sp,
          ),
        ),
      ),
    );
  }

  Widget _buildCoinList(
    BuildContext context,
    HomeMarketWatchCategory category,
  ) {
    return Column(
      children: [
        for (final coin in category.coins)
          HomeMarketWatchCoinRow(
            coin: coin,
            onTap: () =>
                MarketWatchController.navigateToCoinDetails(context, coin),
          ),
      ],
    );
  }
}
