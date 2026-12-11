import 'package:gecko/core/controller/home_wallet_card_controller.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class HomeWalletCardAmount extends StatelessWidget {
  const HomeWalletCardAmount({
    required this.amount,
    required this.currencySymbol,
    required this.isHidden,
    required this.foreground,
    super.key,
  });

  final double? amount;
  final String currencySymbol;
  final bool isHidden;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    final style = context.textStyles.headlineLarge?.copyWith(
      color: foreground,
      fontWeight: FontWeight.bold,
      letterSpacing: -1,
    );

    final formattedAmount = amount == null
        ? '—'
        : HomeWalletCardController.formatCurrency(amount!, currencySymbol);
    return Semantics(
      label: isHidden
          ? 'Balance hidden'
          : 'Total balance $formattedAmount',
      child: ExcludeSemantics(
        child: SizedBox(
          width: double.infinity,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: isHidden
                ? Align(
                    key: const ValueKey('hidden'),
                    alignment: Alignment.centerLeft,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '$currencySymbol ••••••',
                        maxLines: 1,
                        style: style,
                      ),
                    ),
                  )
                : amount == null
                ? Align(
                    key: const ValueKey('unavailable'),
                    alignment: Alignment.centerLeft,
                    child: Text(
                      '$currencySymbol —',
                      maxLines: 1,
                      style: style,
                    ),
                  )
                : TweenAnimationBuilder<double>(
                    key: const ValueKey('visible'),
                    tween: Tween(begin: 0, end: amount!),
                    duration: const Duration(milliseconds: 900),
                    curve: Curves.easeOutCubic,
                    builder: (_, value, _) => Align(
                      alignment: Alignment.centerLeft,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          HomeWalletCardController.formatCurrency(
                            value,
                            currencySymbol,
                          ),
                          maxLines: 1,
                          style: style,
                        ),
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
