import 'package:gecko/core/error/market_data_exception.dart';
import 'package:gecko/core/network/dio_client.dart';
import 'package:gecko/feature/home/data/models/coin_market_model.dart';

abstract interface class HomeMarketRemoteDataSource {
  Future<List<CoinMarketModel>> getMarketCoins();
}

class HomeMarketRemoteDataSourceImpl implements HomeMarketRemoteDataSource {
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
        'vs_currency': client.vsCurrency,
        'order': 'market_cap_desc',
        'per_page': client.marketPageSize,
        'page': 1,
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
          return CoinMarketModel.fromJson(
            item,
            quoteCurrency: client.vsCurrency,
          );
        })
        .toList(growable: false);
  }
}
