import 'package:gecko/core/di/injection_container.dart';
import 'package:gecko/core/network/dio_client.dart';
import 'package:gecko/feature/market/data/datasource/market_overview_remote_data_source.dart';
import 'package:gecko/feature/market/data/repositories/market_overview_repository_impl.dart';
import 'package:gecko/feature/market/domain/repositories/market_overview_repository.dart';
import 'package:gecko/feature/market/domain/usecase/get_market_overview.dart';
import 'package:gecko/feature/market/presentation/bloc/market_overview_bloc.dart';

void initMarketDependencies() {
  sl.registerLazySingleton<MarketOverviewRemoteDataSource>(
    () => MarketOverviewRemoteDataSourceImpl(client: sl<DioClient>()),
  );
  sl.registerLazySingleton<MarketOverviewRepository>(
    () => MarketOverviewRepositoryImpl(
      remoteDataSource: sl<MarketOverviewRemoteDataSource>(),
    ),
  );
  sl.registerLazySingleton<GetMarketOverview>(
    () => GetMarketOverview(sl<MarketOverviewRepository>()),
  );
  sl.registerFactory<MarketOverviewBloc>(
    () => MarketOverviewBloc(sl<GetMarketOverview>()),
  );
}
