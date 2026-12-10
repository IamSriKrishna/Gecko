import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_event.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_state.dart';
import 'package:gecko/feature/home/presentation/widgets/add_money/deposit_confirmation_dialog.dart';
import 'package:material_ui/material_ui.dart';

class AddMoneyController extends ChangeNotifier {
  static const quickAmounts = [25, 50, 100, 250];

  final formKey = GlobalKey<FormState>();
  final amountController = TextEditingController();

  double get amount => double.tryParse(amountController.text.trim()) ?? 0;

  static String formatCurrency(double value) => '\$${value.toStringAsFixed(2)}';

  void amountChanged() => notifyListeners();

  String? validateAmount(String? value) {
    final enteredAmount = double.tryParse(value?.trim() ?? '');
    if (enteredAmount == null || !enteredAmount.isFinite) {
      return 'Enter a valid amount.';
    }
    if (enteredAmount <= 0) {
      return 'Amount must be greater than zero.';
    }
    return null;
  }

  void selectQuickAmount(int quickAmount) {
    amountController.text = quickAmount.toString();
    amountController.selection = TextSelection.collapsed(
      offset: amountController.text.length,
    );
    amountChanged();
  }

  bool shouldListenToWalletUpdate(
    DashboardState previous,
    DashboardState current,
  ) {
    return previous.walletUpdateStatus != current.walletUpdateStatus &&
        (current.walletUpdateStatus == WalletUpdateStatus.success ||
            current.walletUpdateStatus == WalletUpdateStatus.failure);
  }

  void submitDeposit(BuildContext context) {
    if (!formKey.currentState!.validate()) {
      return;
    }
    context.read<DashboardBloc>().add(AdjustWalletBalance(delta: amount));
  }

  Future<void> handleWalletUpdate(
    BuildContext context,
    DashboardState state,
  ) async {
    if (state.walletUpdateStatus == WalletUpdateStatus.success) {
      await _showDepositConfirmation(context);
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Could not save your deposit: ${state.walletUpdateError}',
          ),
        ),
      );
  }

  Future<void> _showDepositConfirmation(BuildContext context) async {
    await showDepositConfirmationDialog(
      context,
      amountLabel: formatCurrency(amount),
      onBackToWallet: () {
        _clearAmount();
        Navigator.of(context).maybePop();
      },
      onClose: _clearAmount,
    );
  }

  void _clearAmount() {
    amountController.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    amountController.dispose();
    super.dispose();
  }
}
