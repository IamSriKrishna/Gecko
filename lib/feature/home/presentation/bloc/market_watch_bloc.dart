import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/core/cache/wishlist_data_source.dart';
import 'package:gecko/core/usecase/use_case.dart';
import 'package:gecko/feature/home/domain/usecases/get_market_coins.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_event.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_state.dart';

class MarketWatchBloc extends Bloc<MarketWatchEvent, MarketWatchState> {
  final GetMarketCoins getMarketCoins;
  final WishlistDataSource wishlistDataSource;

  MarketWatchBloc({
    required this.getMarketCoins,
    required this.wishlistDataSource,
  }) : super(const MarketWatchState.initial()) {
    on<LoadMarketWatchCoins>(_onLoadMarketWatchCoins);
    on<ToggleFavoriteCoin>(_onToggleFavoriteCoin);
    on<SelectMarketWatchCategory>(_onSelectMarketWatchCategory);
  }

  void _onSelectMarketWatchCategory(
    SelectMarketWatchCategory event,
    Emitter<MarketWatchState> emit,
  ) {
    emit(state.copyWith(selectedCategoryIndex: event.index));
  }

  Future<void> _onLoadMarketWatchCoins(
    LoadMarketWatchCoins event,
    Emitter<MarketWatchState> emit,
  ) async {
    final favoriteCoinIds = await wishlistDataSource.getFavoriteIds();
    emit(
      const MarketWatchState(status: MarketWatchStatus.loading).copyWith(
        favoriteCoinIds: favoriteCoinIds,
        selectedCategoryIndex: state.selectedCategoryIndex,
      ),
    );
    final result = await getMarketCoins(const NoParams());
    result.fold(
      (failure) => emit(
        MarketWatchState(
          status: MarketWatchStatus.failure,
          selectedCategoryIndex: state.selectedCategoryIndex,
          favoriteCoinIds: favoriteCoinIds,
          errorMessage: failure.message,
        ),
      ),
      (coins) => emit(
        MarketWatchState(
          status: MarketWatchStatus.success,
          selectedCategoryIndex: state.selectedCategoryIndex,
          coins: coins,
          favoriteCoinIds: favoriteCoinIds,
        ),
      ),
    );
  }

  Future<void> _onToggleFavoriteCoin(
    ToggleFavoriteCoin event,
    Emitter<MarketWatchState> emit,
  ) async {
    final isFavorite = state.favoriteCoinIds.contains(event.coinId);
    final updatedFavoriteIds = {...state.favoriteCoinIds};
    if (isFavorite) {
      updatedFavoriteIds.remove(event.coinId);
    } else {
      updatedFavoriteIds.add(event.coinId);
    }

    await wishlistDataSource.setFavorite(event.coinId, isFavorite: !isFavorite);
    emit(state.copyWith(favoriteCoinIds: updatedFavoriteIds));
  }
}
