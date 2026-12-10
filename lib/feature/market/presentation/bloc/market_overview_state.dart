import 'package:equatable/equatable.dart';
import 'package:gecko/feature/market/domain/entities/market_overview.dart';

enum MarketOverviewStatus { initial, loading, success, failure }

class MarketOverviewState extends Equatable {
  const MarketOverviewState({
    required this.status,
    this.overview,
    this.errorMessage,
  });

  const MarketOverviewState.initial()
    : status = MarketOverviewStatus.initial,
      overview = null,
      errorMessage = null;

  final MarketOverviewStatus status;
  final MarketOverview? overview;
  final String? errorMessage;

  MarketOverviewState copyWith({
    MarketOverviewStatus? status,
    MarketOverview? overview,
    String? errorMessage,
  }) => MarketOverviewState(
    status: status ?? this.status,
    overview: overview ?? this.overview,
    errorMessage: errorMessage,
  );

  @override
  List<Object?> get props => [status, overview, errorMessage];
}
