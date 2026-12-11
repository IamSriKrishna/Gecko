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

class HomeMarketWatchWidget extends StatefulWidget {
  final VoidCallback? onViewAll;

  const HomeMarketWatchWidget({super.key, this.onViewAll});

  @override
  State<HomeMarketWatchWidget> createState() => _HomeMarketWatchWidgetState();
}

enum _MarketWatchSort { defaultOrder, name, price, change }

class _HomeMarketWatchWidgetState extends State<HomeMarketWatchWidget> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  _MarketWatchSort _sort = _MarketWatchSort.defaultOrder;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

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
                SizedBox(height: 12.h),
                _buildSearchAndSort(context),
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
      MarketWatchStatus.success => _buildSearchResults(context, category),
    };
  }

  Widget _buildSearchResults(
    BuildContext context,
    HomeMarketWatchCategory category,
  ) {
    final query = _searchQuery.trim().toLowerCase();
    final coins = category.coins
        .where(
          (coin) =>
              query.isEmpty ||
              coin.name.toLowerCase().contains(query) ||
              coin.symbol.toLowerCase().contains(query),
        )
        .toList();

    switch (_sort) {
      case _MarketWatchSort.defaultOrder:
        break;
      case _MarketWatchSort.name:
        coins.sort((first, second) => first.name.compareTo(second.name));
      case _MarketWatchSort.price:
        coins.sort(
          (first, second) => (second.price ?? double.negativeInfinity)
              .compareTo(first.price ?? double.negativeInfinity),
        );
      case _MarketWatchSort.change:
        coins.sort(
          (first, second) => (second.changePercent ?? double.negativeInfinity)
              .compareTo(first.changePercent ?? double.negativeInfinity),
        );
    }

    if (coins.isEmpty) {
      return _searchQuery.trim().isNotEmpty
          ? _buildNoSearchResults(context)
          : _buildEmptyState(context, category.title);
    }

    return _buildCoinList(
      context,
      HomeMarketWatchCategory(
        title: category.title,
        coins: coins.take(10).toList(),
      ),
    );
  }

  Widget _buildSearchAndSort(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _searchQuery = value),
            style: context.textStyles.bodyMedium?.copyWith(
              color: context.color.onPrimary,
              fontSize: 13.sp,
            ),
            decoration: InputDecoration(
              hintText: 'Search coins',
              hintStyle: context.textStyles.bodyMedium?.copyWith(
                color: context.color.onSecondary,
                fontSize: 13.sp,
              ),
              prefixIcon: Icon(
                Icons.search,
                color: context.color.onSecondary,
                size: 19.r,
              ),
              suffixIcon: _searchQuery.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _searchQuery = '');
                      },
                      icon: Icon(Icons.close, size: 17.r),
                    ),
              filled: true,
              fillColor: context.color.onSecondaryContainer.withValues(
                alpha: 0.35,
              ),
              contentPadding: EdgeInsets.symmetric(vertical: 10.h),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(
                  color: context.color.onSecondaryContainer,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.r),
                borderSide: BorderSide(color: context.color.tertiary),
              ),
            ),
          ),
        ),
        SizedBox(width: 8.w),
        PopupMenuButton<_MarketWatchSort>(
          elevation: context.theme.brightness == Brightness.dark ? 0 : 8,
          tooltip: 'Sort coins',
          initialValue: _sort,
          onSelected: (sort) => setState(() => _sort = sort),
          itemBuilder: (context) => const [
            PopupMenuItem(
              value: _MarketWatchSort.defaultOrder,
              child: Text('Default order'),
            ),
            PopupMenuItem(
              value: _MarketWatchSort.name,
              child: Text('Name A to Z'),
            ),
            PopupMenuItem(
              value: _MarketWatchSort.price,
              child: Text('Price: high to low'),
            ),
            PopupMenuItem(
              value: _MarketWatchSort.change,
              child: Text('24h change: high to low'),
            ),
          ],
          child: Container(
            width: 44.r,
            height: 44.r,
            decoration: BoxDecoration(
              color: context.color.onSecondaryContainer.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(color: context.color.onSecondaryContainer),
            ),
            child: Icon(Icons.sort, color: context.color.onPrimary, size: 20.r),
          ),
        ),
      ],
    );
  }

  Widget _buildNoSearchResults(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 24.h),
      child: Center(
        child: Text(
          'No coins match your search.',
          style: context.textStyles.bodyMedium?.copyWith(
            color: context.color.onSecondary,
            fontSize: 13.sp,
          ),
        ),
      ),
    );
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
                widget.onViewAll ??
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
