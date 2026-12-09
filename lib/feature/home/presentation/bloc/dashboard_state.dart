import 'package:equatable/equatable.dart';

class DashboardState extends Equatable {
  final int index;

  const new({required this.index});

  factory DashboardState.initial() {
    return DashboardState(index: 0);
  }

  DashboardState copyWith({int? index}) {
    return DashboardState(index: index ?? this.index);
  }

  @override
  List<Object?> get props => [index];
}
