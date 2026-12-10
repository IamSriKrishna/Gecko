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
