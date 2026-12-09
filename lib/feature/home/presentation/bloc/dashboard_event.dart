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
