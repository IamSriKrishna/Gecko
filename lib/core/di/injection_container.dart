import 'package:gecko/core/cache/app_database.dart';
import 'package:gecko/core/cache/display_currency_data_source.dart';
import 'package:gecko/core/cache/wallet_data_source.dart';
import 'package:gecko/core/cache/wishlist_data_source.dart';
import 'package:gecko/core/bloc/display_currency_bloc.dart';
import 'package:gecko/core/di/home_injection.dart';
import 'package:gecko/core/di/market_injection.dart';
import 'package:gecko/core/network/dio_client.dart';
import 'package:get_it/get_it.dart';
import 'package:sembast/sembast.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies({
  required String apiKey,
  required String apiBaseUrl,
  required String marketCurrency,
  required int marketPageSize,
  required SharedPreferences preferences,
}) async {
  sl.registerSingleton<SharedPreferences>(preferences);
  await _initCore(
    apiKey: apiKey,
    apiBaseUrl: apiBaseUrl,
    marketCurrency: marketCurrency,
    marketPageSize: marketPageSize,
  );
  initHomeDependencies();
  initMarketDependencies();
}

Future<void> _initCore({
  required String apiKey,
  required String apiBaseUrl,
  required String marketCurrency,
  required int marketPageSize,
}) async {
  final database = await openAppDatabase();
  sl.registerLazySingleton<Database>(() => database);
  sl.registerLazySingleton<WishlistDataSource>(
    () => WishlistDataSource(database: sl<Database>()),
  );
  sl.registerLazySingleton<DisplayCurrencyDataSource>(
    () => DisplayCurrencyDataSource(database: sl<Database>()),
  );
  sl.registerFactory<DisplayCurrencyBloc>(
    () => DisplayCurrencyBloc(sl<DisplayCurrencyDataSource>()),
  );
  sl.registerLazySingleton<WalletDataSource>(
    () => WalletDataSource(database: sl<Database>()),
  );
  sl.registerLazySingleton<DioClient>(
    () => DioClient(
      baseUrl: apiBaseUrl,
      apiKey: apiKey,
      vsCurrency: marketCurrency,
      marketPageSize: marketPageSize,
    ),
  );
}
