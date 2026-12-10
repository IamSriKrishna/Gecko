import 'package:gecko/core/error/market_data_exception.dart';
import 'package:gecko/core/network/dio_client.dart';
import 'package:gecko/feature/market/data/models/market_overview_model.dart';

abstract interface class MarketOverviewRemoteDataSource {
  Future<MarketOverviewModel> getMarketOverview();
}

class MarketOverviewRemoteDataSourceImpl
    implements MarketOverviewRemoteDataSource {
  const MarketOverviewRemoteDataSourceImpl({required this.client});

  final DioClient client;

  @override
  Future<MarketOverviewModel> getMarketOverview() async {
    if (!client.hasApiKey) {
      throw const MarketDataException(
        'CoinGecko API key is missing. Configure COINGECKO_DEMO_API_KEY.',
      );
    }

    final responses = await Future.wait([
      client.get<Object?>('/api/v3/global'),
      client.get<Object?>('/api/v3/global/decentralized_finance_defi'),
    ]);

    return MarketOverviewModel.fromResponses(
      globalResponse: responses[0].data,
      defiResponse: responses[1].data,
    );
  }
}
