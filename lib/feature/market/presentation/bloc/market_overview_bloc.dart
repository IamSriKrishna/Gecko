import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/core/usecase/use_case.dart';
import 'package:gecko/feature/market/domain/usecase/get_market_overview.dart';
import 'package:gecko/feature/market/presentation/bloc/market_overview_event.dart';
import 'package:gecko/feature/market/presentation/bloc/market_overview_state.dart';

class MarketOverviewBloc
    extends Bloc<MarketOverviewEvent, MarketOverviewState> {
  MarketOverviewBloc(this._getMarketOverview)
    : super(const MarketOverviewState.initial()) {
    on<LoadMarketOverview>(_onLoadMarketOverview);
  }

  final GetMarketOverview _getMarketOverview;

  Future<void> _onLoadMarketOverview(
    LoadMarketOverview event,
    Emitter<MarketOverviewState> emit,
  ) async {
    emit(state.copyWith(status: MarketOverviewStatus.loading));
    final result = await _getMarketOverview(const NoParams());
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: MarketOverviewStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (overview) => emit(
        state.copyWith(
          status: MarketOverviewStatus.success,
          overview: overview,
          errorMessage: null,
        ),
      ),
    );
  }
}
