import 'package:gecko/feature/home/domain/entities/market_coin.dart';

class CoinMarketModel extends MarketCoin {
  const CoinMarketModel({
    required super.id,
    required super.symbol,
    required super.name,
    required super.sparklinePrices,
    super.quoteCurrency,
    super.imageUrl,
    super.currentPrice,
    super.marketCap,
    super.marketCapRank,
    super.totalVolume,
    super.high24h,
    super.low24h,
    super.priceChange24h,
    super.priceChangePercentage24h,
    super.priceChangePercentage1h,
    super.priceChangePercentage7d,
    super.circulatingSupply,
    super.allTimeHigh,
  });

  factory CoinMarketModel.fromJson(
    Map<String, dynamic> json, {
    required String quoteCurrency,
  }) {
    final sparkline = json['sparkline_in_7d'];
    List<double> sparklinePrices = const [];

    if (sparkline != null) {
      if (sparkline is! Map<String, dynamic>) {
        throw const FormatException(
          'The "sparkline_in_7d" field must be an object.',
        );
      }
      final prices = sparkline['price'];
      if (prices != null) {
        if (prices is! List) {
          throw const FormatException(
            'The sparkline "price" field must be a list.',
          );
        }
        sparklinePrices = prices
            .map((value) => _requiredNumber(value, 'sparkline price'))
            .toList(growable: false);
      }
    }

    final sevenDayChange = _optionalNumberFromKeys(json, [
      'price_change_percentage_7d_in_currency',
      'price_change_percentage_7d',
    ]);

    return CoinMarketModel(
      id: _requiredString(json, 'id'),
      symbol: _requiredString(json, 'symbol'),
      name: _requiredString(json, 'name'),
      quoteCurrency: quoteCurrency.toUpperCase(),
      imageUrl: _optionalString(json, 'image'),
      currentPrice: _optionalNumber(json, 'current_price'),
      marketCap: _optionalNumber(json, 'market_cap'),
      marketCapRank: _optionalInteger(json, 'market_cap_rank'),
      totalVolume: _optionalNumber(json, 'total_volume'),
      high24h: _optionalNumber(json, 'high_24h'),
      low24h: _optionalNumber(json, 'low_24h'),
      priceChange24h: _optionalNumber(json, 'price_change_24h'),
      priceChangePercentage24h: _optionalNumber(
        json,
        'price_change_percentage_24h',
      ),
      priceChangePercentage1h: _optionalNumberFromKeys(json, [
        'price_change_percentage_1h_in_currency',
        'price_change_percentage_1h',
      ]),
      priceChangePercentage7d:
          sevenDayChange ?? _calculatePercentageChange(sparklinePrices),
      circulatingSupply: _optionalNumber(json, 'circulating_supply'),
      allTimeHigh: _optionalNumber(json, 'ath'),
      sparklinePrices: sparklinePrices,
    );
  }

  static String _requiredString(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value is String && value.isNotEmpty) return value;
    throw FormatException('The "$key" field must be a non-empty string.');
  }

  static String? _optionalString(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value == null) return null;
    if (value is String) return value;
    throw FormatException('The "$key" field must be a string or null.');
  }

  static double? _optionalNumber(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value == null) return null;
    if (value is num) return value.toDouble();
    throw FormatException('The "$key" field must be a number or null.');
  }

  static double? _optionalNumberFromKeys(
    Map<String, dynamic> json,
    List<String> keys,
  ) {
    for (final key in keys) {
      if (json.containsKey(key)) return _optionalNumber(json, key);
    }
    return null;
  }

  static int? _optionalInteger(Map<String, dynamic> json, String key) {
    final value = json[key];
    if (value == null) return null;
    if (value is int) return value;
    throw FormatException('The "$key" field must be an integer or null.');
  }

  static double _requiredNumber(Object? value, String field) {
    if (value is num) return value.toDouble();
    throw FormatException('The $field must be a number.');
  }

  static double? _calculatePercentageChange(List<double> prices) {
    if (prices.length < 2 || prices.first == 0) return null;
    return (prices.last - prices.first) / prices.first * 100;
  }
}
