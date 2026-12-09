import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_event.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(DashboardState.initial()) {
    on<UpdateDashboardIndex>(_onUpdateDashboardIndex);
  }

  void _onUpdateDashboardIndex(
    UpdateDashboardIndex event,
    Emitter<DashboardState> emit,
  ) {
    emit(state.copyWith(index: event.index));
  }
}
