import 'package:gecko/core/di/injection_container.dart';
import 'package:gecko/core/cache/wallet_data_source.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/data/datasources/home_market_remote_data_source.dart';
import 'package:gecko/feature/home/data/repositories/home_market_repository_impl.dart';
import 'package:gecko/feature/home/domain/repositories/home_market_repository.dart';
import 'package:gecko/feature/home/domain/usecases/get_market_coins.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:gecko/core/network/dio_client.dart';
import 'package:gecko/core/cache/wishlist_data_source.dart';

void initHomeDependencies() {
  sl.registerFactory<DashboardBloc>(
    () => DashboardBloc(sl<WalletDataSource>()),
  );
  sl.registerLazySingleton<HomeMarketRemoteDataSource>(
    () => HomeMarketRemoteDataSourceImpl(client: sl<DioClient>()),
  );
  sl.registerLazySingleton<HomeMarketRepository>(
    () => HomeMarketRepositoryImpl(
      remoteDataSource: sl<HomeMarketRemoteDataSource>(),
    ),
  );
  sl.registerLazySingleton<GetMarketCoins>(
    () => GetMarketCoins(sl<HomeMarketRepository>()),
  );
  sl.registerFactory<MarketWatchBloc>(
    () => MarketWatchBloc(
      getMarketCoins: sl<GetMarketCoins>(),
      wishlistDataSource: sl<WishlistDataSource>(),
    ),
  );
}
