import 'package:equatable/equatable.dart';

enum WalletUpdateStatus { idle, saving, success, failure }

class DashboardState extends Equatable {
  final int index;
  final double balance;
  final bool isBalanceHidden;
  final WalletUpdateStatus walletUpdateStatus;
  final String? walletUpdateError;

  const new({
    required this.index,
    required this.balance,
    this.isBalanceHidden = false,
    this.walletUpdateStatus = WalletUpdateStatus.idle,
    this.walletUpdateError,
  });

  factory DashboardState.initial() {
    return DashboardState(index: 0, balance: 100);
  }

  DashboardState copyWith({
    int? index,
    double? balance,
    bool? isBalanceHidden,
    WalletUpdateStatus? walletUpdateStatus,
    String? walletUpdateError,
    bool clearWalletUpdateError = false,
  }) {
    return DashboardState(
      index: index ?? this.index,
      balance: balance ?? this.balance,
      isBalanceHidden: isBalanceHidden ?? this.isBalanceHidden,
      walletUpdateStatus: walletUpdateStatus ?? this.walletUpdateStatus,
      walletUpdateError: clearWalletUpdateError
          ? null
          : walletUpdateError ?? this.walletUpdateError,
    );
  }

  @override
  List<Object?> get props => [
    index,
    balance,
    isBalanceHidden,
    walletUpdateStatus,
    walletUpdateError,
  ];
}
