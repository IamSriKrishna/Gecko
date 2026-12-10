import 'package:equatable/equatable.dart';
import 'package:gecko/feature/home/domain/entities/market_coin.dart';

enum MarketWatchStatus { initial, loading, success, failure }

class MarketWatchState extends Equatable {
  final MarketWatchStatus status;
  final int selectedCategoryIndex;
  final List<MarketCoin> coins;
  final Set<String> favoriteCoinIds;
  final String? errorMessage;

  const MarketWatchState({
    required this.status,
    this.selectedCategoryIndex = 1,
    this.coins = const [],
    this.favoriteCoinIds = const {},
    this.errorMessage,
  });

  const MarketWatchState.initial()
    : status = MarketWatchStatus.initial,
      selectedCategoryIndex = 1,
      coins = const [],
      favoriteCoinIds = const {},
      errorMessage = null;

  MarketWatchState copyWith({
    MarketWatchStatus? status,
    int? selectedCategoryIndex,
    List<MarketCoin>? coins,
    Set<String>? favoriteCoinIds,
    String? errorMessage,
  }) => MarketWatchState(
    status: status ?? this.status,
    selectedCategoryIndex: selectedCategoryIndex ?? this.selectedCategoryIndex,
    coins: coins ?? this.coins,
    favoriteCoinIds: favoriteCoinIds ?? this.favoriteCoinIds,
    errorMessage: errorMessage ?? this.errorMessage,
  );

  @override
  List<Object?> get props => [
    status,
    selectedCategoryIndex,
    coins,
    favoriteCoinIds,
    errorMessage,
  ];
}
