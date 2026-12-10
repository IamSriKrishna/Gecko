import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_event.dart';
import 'package:material_ui/material_ui.dart';

class SwapCoinController {
  const SwapCoinController();

  static String formatUsdcBalance(double balance) =>
      '${balance.toStringAsFixed(2)} USDC';

  void simulateSwap(BuildContext context) {
    context.read<DashboardBloc>().add(const AdjustWalletBalance(delta: -0.40));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text('Demo swap updated your displayed balance.'),
        ),
      );
  }
}
