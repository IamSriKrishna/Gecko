import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_event.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_state.dart';
import 'package:gecko/feature/home/presentation/widgets/send_crypto/transfer_confirmation_dialog.dart';
import 'package:material_ui/material_ui.dart';

class SendCryptoController extends ChangeNotifier {
  static const quickAmounts = [25, 50, 100];

  final formKey = GlobalKey<FormState>();
  final amountController = TextEditingController();

  double get amount => double.tryParse(amountController.text.trim()) ?? 0;

  static String formatCurrency(double value) => '\$${value.toStringAsFixed(2)}';

  static String formatUsdc(double value) => '${value.toStringAsFixed(2)} USDC';

  void amountChanged() => notifyListeners();

  String? validateAmount(String? value, double balance) {
    final enteredAmount = double.tryParse(value?.trim() ?? '');
    if (enteredAmount == null ||
        !enteredAmount.isFinite ||
        enteredAmount <= 0) {
      return 'Enter an amount greater than zero.';
    }
    if (enteredAmount > balance) {
      return 'Amount exceeds your available balance.';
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

  double balanceAfterTransfer(double balance) =>
      (balance - amount).clamp(0, double.infinity);

  bool shouldListenToWalletUpdate(
    DashboardState previous,
    DashboardState current,
  ) {
    return previous.walletUpdateStatus != current.walletUpdateStatus &&
        (current.walletUpdateStatus == WalletUpdateStatus.success ||
            current.walletUpdateStatus == WalletUpdateStatus.failure);
  }

  void submitTransfer(BuildContext context, double balance) {
    if (!formKey.currentState!.validate() || amount > balance) {
      return;
    }
    context.read<DashboardBloc>().add(AdjustWalletBalance(delta: -amount));
  }

  Future<void> handleWalletUpdate(
    BuildContext context,
    DashboardState state,
  ) async {
    if (state.walletUpdateStatus == WalletUpdateStatus.success) {
      await _showTransferConfirmation(context, amount: amount);
      return;
    }

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            'Could not save your transfer: ${state.walletUpdateError}',
          ),
        ),
      );
  }

  Future<void> _showTransferConfirmation(
    BuildContext context, {
    required double amount,
  }) async {
    await showTransferConfirmationDialog(
      context,
      amountLabel: formatCurrency(amount),
      recipient: 'Demo wallet',
      onBackToWallet: () => Navigator.of(context).maybePop(),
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
