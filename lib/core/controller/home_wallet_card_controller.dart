import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_event.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class HomeWalletCardController {
  HomeWalletCardController._();

  static const _movements = [
    0.35,
    0.40,
    0.37,
    0.46,
    0.43,
    0.52,
    0.48,
    0.55,
    0.50,
    0.62,
    0.59,
    0.68,
    0.64,
    0.68,
    1.00,
  ];

  static List<double> chartValues(double amount) {
    if (amount <= 0) return List.filled(24, 0);
    return _movements.map((movement) => amount * movement).toList();
  }

  static String formatCurrency(double value, String currencySymbol) {
    return NumberFormat.currency(
      symbol: currencySymbol,
      decimalDigits: 2,
    ).format(value);
  }

  static void toggleBalanceVisibility(BuildContext context) {
    context.read<DashboardBloc>().add(const ToggleBalanceVisibility());
  }
}
