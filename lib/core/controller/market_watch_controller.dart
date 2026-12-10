import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/core/router/route_key.dart';
import 'package:gecko/feature/home/domain/entities/market_coin.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_event.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_state.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class MarketWatchController {
  const MarketWatchController({required this.categories});

  final List<HomeMarketWatchCategory> categories;

  static HomeMarketWatchCoin fromEntity(MarketCoin coin) {
    final symbol = coin.symbol.toUpperCase();
    return HomeMarketWatchCoin(
      id: coin.id,
      name: coin.name,
      symbol: symbol,
      icon: symbol.substring(0, 1),
      iconColor: _iconColor(coin.id),
      imageUrl: coin.imageUrl,
      price: coin.currentPrice,
      changePercent: coin.priceChangePercentage24h,
      changePercent1h: coin.priceChangePercentage1h,
      changePercent7d: coin.priceChangePercentage7d,
      priceChange24h: coin.priceChange24h,
      priceDecimalDigits: (coin.currentPrice ?? 0) < 1 ? 4 : 2,
      trend: coin.sparklinePrices,
      marketCap: _compactCurrency(coin.marketCap),
      volume24h: _compactCurrency(coin.totalVolume),
      circulatingSupply: coin.circulatingSupply == null
          ? null
          : '${NumberFormat.compact().format(coin.circulatingSupply)} $symbol',
      allTimeHigh: _currency(coin.allTimeHigh),
    );
  }

  static List<HomeMarketWatchCategory> homeCategories(MarketWatchState state) {
    final coins = state.status == MarketWatchStatus.success
        ? state.coins.map(fromEntity).toList()
        : <HomeMarketWatchCoin>[];
    final gainers =
        coins.where((coin) => (coin.changePercent ?? 0) > 0).toList()..sort(
          (first, second) =>
              second.changePercent!.compareTo(first.changePercent!),
        );
    final losers = coins.where((coin) => (coin.changePercent ?? 0) < 0).toList()
      ..sort(
        (first, second) =>
            first.changePercent!.compareTo(second.changePercent!),
      );

    return [
      HomeMarketWatchCategory(
        title: 'Watchlist',
        coins: coins
            .where((coin) => state.favoriteCoinIds.contains(coin.id))
            .toList(),
      ),
      HomeMarketWatchCategory(title: 'Trending', coins: coins),
      HomeMarketWatchCategory(
        title: 'Top gainers',
        coins: gainers.take(10).toList(),
      ),
      HomeMarketWatchCategory(
        title: 'Top losers',
        coins: losers.take(10).toList(),
      ),
    ];
  }

  static int selectedHomeCategoryIndex(MarketWatchState state, int count) {
    if (count == 0) return 0;
    return state.selectedCategoryIndex >= 0 &&
            state.selectedCategoryIndex < count
        ? state.selectedCategoryIndex
        : 0;
  }

  static HomeMarketWatchCategory allCryptocurrencies(MarketWatchState state) {
    return HomeMarketWatchCategory(
      title: 'All cryptocurrencies',
      coins: state.coins.map(fromEntity).toList(),
    );
  }

  static String formatPrice(HomeMarketWatchCoin coin) {
    if (coin.price == null) return '—';
    return NumberFormat.currency(
      symbol: coin.currencySymbol,
      decimalDigits:
          coin.priceDecimalDigits ?? (coin.price!.abs() >= 1 ? 2 : 4),
    ).format(coin.price);
  }

  static String formatPercent(double? changePercent) {
    if (changePercent == null) return '—';
    return '${changePercent >= 0 ? '+' : ''}${changePercent.toStringAsFixed(2)}%';
  }

  static String emptyCategoryMessage(String categoryTitle) =>
      categoryTitle == 'Watchlist' ? 'No wishlist added.' : 'No coins to show.';

  static void retry(BuildContext context) {
    context.read<MarketWatchBloc>().add(const LoadMarketWatchCoins());
  }

  static void selectCategory(BuildContext context, int index) {
    context.read<MarketWatchBloc>().add(SelectMarketWatchCategory(index));
  }

  static void openAllCoins(BuildContext context, MarketWatchState state) {
    context.pushNamed(
      RouteKey.marketWatch,
      extra: [allCryptocurrencies(state)],
    );
  }

  static void navigateToCoinDetails(
    BuildContext context,
    HomeMarketWatchCoin coin,
  ) {
    context.pushNamed(RouteKey.coinDetails, extra: coin);
  }

  List<HomeMarketWatchCategory> visibleCategories(MarketWatchState state) {
    final watchlist = state.coins
        .where((coin) => state.favoriteCoinIds.contains(coin.id))
        .map(fromEntity)
        .toList();

    return categories
        .map(
          (category) => category.title == 'Watchlist'
              ? HomeMarketWatchCategory(title: category.title, coins: watchlist)
              : category,
        )
        .toList();
  }

  void openCoinDetails(BuildContext context, HomeMarketWatchCoin coin) {
    MarketWatchController.navigateToCoinDetails(context, coin);
  }

  static Color _iconColor(String id) => switch (id) {
    'bitcoin' => const Color(0xFFF7931A),
    'ethereum' => const Color(0xFF627EEA),
    'tether' => const Color(0xFF26A17B),
    'binancecoin' => const Color(0xFFF0B90B),
    'solana' => const Color(0xFF9945FF),
    'ripple' => const Color(0xFF23292F),
    'usd-coin' => const Color(0xFF2775CA),
    'cardano' => const Color(0xFF0033AD),
    'dogecoin' => const Color(0xFFC2A633),
    'tron' => const Color(0xFFEB0029),
    _ => const Color(0xFF546E7A),
  };

  static String? _compactCurrency(double? value) {
    if (value == null) return null;
    return NumberFormat.compactCurrency(
      symbol: '\$',
      decimalDigits: 2,
    ).format(value);
  }

  static String? _currency(double? value) {
    if (value == null) return null;
    return NumberFormat.currency(
      symbol: '\$',
      decimalDigits: value < 1 ? 4 : 2,
    ).format(value);
  }
}
