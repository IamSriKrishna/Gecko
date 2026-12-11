import 'package:equatable/equatable.dart';

class MarketCoin extends Equatable {
  final String id;
  final String symbol;
  final String name;
  final String quoteCurrency;
  final String? imageUrl;
  final double? currentPrice;
  final double? marketCap;
  final int? marketCapRank;
  final double? totalVolume;
  final double? high24h;
  final double? low24h;
  final double? priceChange24h;
  final double? priceChangePercentage24h;
  final double? priceChangePercentage1h;
  final double? priceChangePercentage7d;
  final double? circulatingSupply;
  final double? allTimeHigh;
  final List<double> sparklinePrices;

  const MarketCoin({
    required this.id,
    required this.symbol,
    required this.name,
    required this.sparklinePrices,
    this.quoteCurrency = 'USD',
    this.imageUrl,
    this.currentPrice,
    this.marketCap,
    this.marketCapRank,
    this.totalVolume,
    this.high24h,
    this.low24h,
    this.priceChange24h,
    this.priceChangePercentage24h,
    this.priceChangePercentage1h,
    this.priceChangePercentage7d,
    this.circulatingSupply,
    this.allTimeHigh,
  });

  @override
  List<Object?> get props => [
    id,
    symbol,
    name,
    quoteCurrency,
    imageUrl,
    currentPrice,
    marketCap,
    marketCapRank,
    totalVolume,
    high24h,
    low24h,
    priceChange24h,
    priceChangePercentage24h,
    priceChangePercentage1h,
    priceChangePercentage7d,
    circulatingSupply,
    allTimeHigh,
    sparklinePrices,
  ];
}
