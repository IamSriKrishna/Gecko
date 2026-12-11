import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_event.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_state.dart';
import 'package:material_ui/material_ui.dart';

class OnBoardCreditCardFailure extends StatelessWidget {
  const OnBoardCreditCardFailure({
    required this.state,
    required this.foreground,
    super.key,
  });

  final MarketWatchState state;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        children: [
          Expanded(
            child: Text(
              state.errorMessage ?? 'Unable to load market data.',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: context.textStyles.bodySmall?.copyWith(color: foreground),
            ),
          ),
          IconButton(
            tooltip: 'Retry market data',
            visualDensity: VisualDensity.compact,
            onPressed: () => context.read<MarketWatchBloc>().add(
              const LoadMarketWatchCoins(),
            ),
            icon: Icon(Icons.refresh, color: foreground, size: 18.r),
          ),
        ],
      ),
    );
  }
}
