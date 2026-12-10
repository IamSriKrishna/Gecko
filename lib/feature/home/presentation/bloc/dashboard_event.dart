import 'package:equatable/equatable.dart';

class DashboardEvent extends Equatable {
  const DashboardEvent();

  @override
  List<Object?> get props => [];
}

class UpdateDashboardIndex extends DashboardEvent {
  final int index;

  const new({required this.index});

  @override
  List<Object?> get props => [index];
}

class LoadWalletBalance extends DashboardEvent {
  const LoadWalletBalance();
}

class AdjustWalletBalance extends DashboardEvent {
  final double delta;

  const AdjustWalletBalance({required this.delta});

  @override
  List<Object?> get props => [delta];
}

class ToggleBalanceVisibility extends DashboardEvent {
  const ToggleBalanceVisibility();
}

class TradeCoin extends DashboardEvent {
  const TradeCoin({
    required this.coinId,
    required this.usdAmount,
    required this.coinPrice,
    required this.isBuy,
  });

  final String coinId;
  final double usdAmount;
  final double coinPrice;
  final bool isBuy;

  @override
  List<Object?> get props => [coinId, usdAmount, coinPrice, isBuy];
}

class SwapCoins extends DashboardEvent {
  const SwapCoins({
    required this.sourceCoinId,
    required this.destinationCoinId,
    required this.sourceQuantity,
    required this.sourceCoinPrice,
    required this.destinationCoinPrice,
  });

  final String sourceCoinId;
  final String destinationCoinId;
  final double sourceQuantity;
  final double sourceCoinPrice;
  final double destinationCoinPrice;

  @override
  List<Object?> get props => [
    sourceCoinId,
    destinationCoinId,
    sourceQuantity,
    sourceCoinPrice,
    destinationCoinPrice,
  ];
}
