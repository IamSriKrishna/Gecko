import 'package:equatable/equatable.dart';

abstract class MarketOverviewEvent extends Equatable {
  const MarketOverviewEvent();

  @override
  List<Object?> get props => [];
}

class LoadMarketOverview extends MarketOverviewEvent {
  const LoadMarketOverview();
}
