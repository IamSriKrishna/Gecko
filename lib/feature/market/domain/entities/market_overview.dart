import 'package:equatable/equatable.dart';

class MarketOverview extends Equatable {
  const MarketOverview({
    required this.marketCapUsd,
    required this.volume24hUsd,
    required this.marketCapChange24hPercent,
    required this.volumeChange24hPercent,
    required this.fearGreedValue,
    required this.fearGreedSentiment,
    required this.defiMarketCapUsd,
    required this.defiVolume24hUsd,
    required this.defiDominancePercent,
    required this.topDefiCoinName,
    required this.topDefiCoinDominancePercent,
    required this.inrPerUsd,
  });

  final double marketCapUsd;
  final double volume24hUsd;
  final double marketCapChange24hPercent;
  final double volumeChange24hPercent;
  final int fearGreedValue;
  final String fearGreedSentiment;
  final double defiMarketCapUsd;
  final double defiVolume24hUsd;
  final double defiDominancePercent;
  final String topDefiCoinName;
  final double topDefiCoinDominancePercent;
  final double inrPerUsd;

  @override
  List<Object?> get props => [
    marketCapUsd,
    volume24hUsd,
    marketCapChange24hPercent,
    volumeChange24hPercent,
    fearGreedValue,
    fearGreedSentiment,
    defiMarketCapUsd,
    defiVolume24hUsd,
    defiDominancePercent,
    topDefiCoinName,
    topDefiCoinDominancePercent,
    inrPerUsd,
  ];
}
