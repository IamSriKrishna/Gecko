import 'package:equatable/equatable.dart';

abstract class MarketWatchEvent extends Equatable {
  const MarketWatchEvent();

  @override
  List<Object?> get props => [];
}

class LoadMarketWatchCoins extends MarketWatchEvent {
  const LoadMarketWatchCoins();
}

class ToggleFavoriteCoin extends MarketWatchEvent {
  final String coinId;

  const ToggleFavoriteCoin(this.coinId);

  @override
  List<Object?> get props => [coinId];
}

class SelectMarketWatchCategory extends MarketWatchEvent {
  final int index;

  const SelectMarketWatchCategory(this.index);

  @override
  List<Object?> get props => [index];
}
