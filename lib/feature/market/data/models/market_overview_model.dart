import 'package:gecko/feature/market/domain/entities/market_overview.dart';

class MarketOverviewModel extends MarketOverview {
  const MarketOverviewModel({
    required super.marketCapUsd,
    required super.volume24hUsd,
    required super.marketCapChange24hPercent,
    required super.volumeChange24hPercent,
    required super.fearGreedValue,
    required super.fearGreedSentiment,
    required super.defiMarketCapUsd,
    required super.defiVolume24hUsd,
    required super.defiDominancePercent,
    required super.topDefiCoinName,
    required super.topDefiCoinDominancePercent,
    required super.inrPerUsd,
  });

  factory MarketOverviewModel.fromResponses({
    required Object? globalResponse,
    required Object? defiResponse,
  }) {
    final global = _responseData(globalResponse, 'global');
    final defi = _responseData(defiResponse, 'DeFi');
    final marketCap = _object(global['total_market_cap'], 'total_market_cap');
    final volume = _object(global['total_volume'], 'total_volume');
    final usdMarketCap = _number(marketCap['usd'], 'total_market_cap.usd');
    final inrMarketCap = _number(marketCap['inr'], 'total_market_cap.inr');
    if (usdMarketCap <= 0 || inrMarketCap <= 0) {
      throw const FormatException(
        'The global response must contain positive USD and INR market caps.',
      );
    }
    final fearAndGreed = _object(
      global['fear_and_greed_index'],
      'fear_and_greed_index',
    );

    return MarketOverviewModel(
      marketCapUsd: usdMarketCap,
      volume24hUsd: _number(volume['usd'], 'total_volume.usd'),
      marketCapChange24hPercent: _number(
        global['market_cap_change_percentage_24h_usd'],
        'market_cap_change_percentage_24h_usd',
      ),
      volumeChange24hPercent: _number(
        global['volume_change_percentage_24h_usd'],
        'volume_change_percentage_24h_usd',
      ),
      fearGreedValue: _number(
        fearAndGreed['value'],
        'fear_and_greed_index.value',
      ).round(),
      fearGreedSentiment: _string(
        fearAndGreed['sentiment'],
        'fear_and_greed_index.sentiment',
      ),
      defiMarketCapUsd: _number(defi['defi_market_cap'], 'defi_market_cap'),
      defiVolume24hUsd: _number(
        defi['trading_volume_24h'],
        'trading_volume_24h',
      ),
      defiDominancePercent: _number(defi['defi_dominance'], 'defi_dominance'),
      topDefiCoinName: _string(defi['top_coin_name'], 'top_coin_name'),
      topDefiCoinDominancePercent: _number(
        defi['top_coin_defi_dominance'],
        'top_coin_defi_dominance',
      ),
      inrPerUsd: inrMarketCap / usdMarketCap,
    );
  }

  static Map<String, dynamic> _responseData(Object? response, String name) {
    final root = _object(response, '$name response');
    return _object(root['data'], '$name response.data');
  }

  static Map<String, dynamic> _object(Object? value, String field) {
    if (value is Map<String, dynamic>) return value;
    throw FormatException('The $field field must be an object.');
  }

  static double _number(Object? value, String field) {
    if (value is num) return value.toDouble();
    if (value is String) {
      final parsed = double.tryParse(value);
      if (parsed != null && parsed.isFinite) return parsed;
    }
    throw FormatException('The $field field must be a number.');
  }

  static String _string(Object? value, String field) {
    if (value is String && value.isNotEmpty) return value;
    throw FormatException('The $field field must be a non-empty string.');
  }
}
