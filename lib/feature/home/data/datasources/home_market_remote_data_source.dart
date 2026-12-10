import 'package:gecko/core/error/market_data_exception.dart';
import 'package:gecko/core/network/dio_client.dart';
import 'package:gecko/feature/home/data/models/coin_market_model.dart';

abstract interface class HomeMarketRemoteDataSource {
  Future<List<CoinMarketModel>> getMarketCoins();
}

class HomeMarketRemoteDataSourceImpl implements HomeMarketRemoteDataSource {
  static const _coinIds = [
    'bitcoin',
    'ethereum',
    'tether',
    'binancecoin',
    'solana',
    'ripple',
    'usd-coin',
    'cardano',
    'dogecoin',
    'tron',
  ];

  final DioClient client;

  const HomeMarketRemoteDataSourceImpl({required this.client});

  @override
  Future<List<CoinMarketModel>> getMarketCoins() async {
    if (!client.hasApiKey) {
      throw const MarketDataException(
        'CoinGecko API key is missing. Configure COINGECKO_DEMO_API_KEY.',
      );
    }

    final response = await client.get<Object?>(
      '/api/v3/coins/markets',
      queryParameters: {
        'vs_currency': 'usd',
        'ids': _coinIds.join(','),
        'price_change_percentage': '1h,24h,7d',
        'sparkline': true,
      },
    );
    final data = response.data;

    if (data is! List) {
      throw const FormatException(
        'CoinGecko returned an unexpected response format.',
      );
    }

    return data
        .map((item) {
          if (item is! Map<String, dynamic>) {
            throw const FormatException(
              'A coin in the CoinGecko response is not a JSON object.',
            );
          }
          return CoinMarketModel.fromJson(item);
        })
        .toList(growable: false);
  }
}
