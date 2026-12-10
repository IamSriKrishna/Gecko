import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/core/cache/wallet_data_source.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_event.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc(this._walletDataSource) : super(DashboardState.initial()) {
    on<UpdateDashboardIndex>(_onUpdateDashboardIndex);
    on<LoadWalletBalance>(_onLoadWalletBalance);
    on<AdjustWalletBalance>(_onAdjustWalletBalance);
    on<ToggleBalanceVisibility>(_onToggleBalanceVisibility);
    add(const LoadWalletBalance());
  }

  final WalletDataSource _walletDataSource;

  void _onUpdateDashboardIndex(
    UpdateDashboardIndex event,
    Emitter<DashboardState> emit,
  ) {
    emit(state.copyWith(index: event.index));
  }

  void _onToggleBalanceVisibility(
    ToggleBalanceVisibility event,
    Emitter<DashboardState> emit,
  ) {
    emit(state.copyWith(isBalanceHidden: !state.isBalanceHidden));
  }

  Future<void> _onLoadWalletBalance(
    LoadWalletBalance event,
    Emitter<DashboardState> emit,
  ) async {
    final balance = await _walletDataSource.getBalance();
    emit(state.copyWith(balance: balance));
  }

  Future<void> _onAdjustWalletBalance(
    AdjustWalletBalance event,
    Emitter<DashboardState> emit,
  ) async {
    emit(
      state.copyWith(
        walletUpdateStatus: WalletUpdateStatus.saving,
        clearWalletUpdateError: true,
      ),
    );
    try {
      final balance = await _walletDataSource.adjustBalance(event.delta);
      emit(
        state.copyWith(
          balance: balance,
          walletUpdateStatus: WalletUpdateStatus.success,
        ),
      );
    } on Object catch (error) {
      emit(
        state.copyWith(
          walletUpdateStatus: WalletUpdateStatus.failure,
          walletUpdateError: error.toString(),
        ),
      );
    }
  }
}
