import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/domain/entities/market_coin.dart';
import 'package:material_ui/material_ui.dart';

class SwapCoinSelector extends StatelessWidget {
  const SwapCoinSelector({
    super.key,
    required this.label,
    required this.coins,
    required this.selectedCoinId,
    required this.onChanged,
  });

  final String label;
  final List<MarketCoin> coins;
  final String? selectedCoinId;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: selectedCoinId,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: context.color.onSecondaryContainer,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14.r),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 13.h),
      ),
      items: [
        for (final coin in coins)
          DropdownMenuItem(
            value: coin.id,
            child: Text(
              '${coin.name} (${coin.symbol.toUpperCase()})',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: coins.isEmpty ? null : onChanged,
    );
  }
}
