import 'package:material_ui/material_ui.dart';

class HomeMarketWatchCategory {
  final String title;
  final List<HomeMarketWatchCoin> coins;

  const HomeMarketWatchCategory({required this.title, required this.coins});
}

class HomeMarketWatchCoin {
  final String id;
  final String name;
  final String symbol;
  final String icon;
  final Color iconColor;
  final double? price;
  final double? changePercent;
  final double? changePercent1h;
  final double? changePercent7d;
  final double? priceChange24h;
  final String currencySymbol;
  final int? priceDecimalDigits;
  final List<double> trend;
  final String? imageUrl;
  final String? marketCap;
  final String? volume24h;
  final String? circulatingSupply;
  final String? allTimeHigh;

  const HomeMarketWatchCoin({
    this.id = '',
    required this.name,
    required this.symbol,
    required this.icon,
    required this.iconColor,
    required this.price,
    required this.changePercent,
    required this.trend,
    this.currencySymbol = '\$',
    this.priceDecimalDigits,
    this.changePercent1h,
    this.changePercent7d,
    this.priceChange24h,
    this.imageUrl,
    this.marketCap,
    this.volume24h,
    this.circulatingSupply,
    this.allTimeHigh,
  });
}
