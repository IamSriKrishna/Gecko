import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/market_watch_controller.dart';
import 'package:gecko/core/theme/context_extension.dart';
import 'package:gecko/core/widgets/switch_theme_btn.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:gecko/feature/explore/presentation/widgets/explore_bitcoin_feature_card.dart';
import 'package:gecko/feature/explore/presentation/widgets/explore_starter_tip.dart';
import 'package:material_ui/material_ui.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(22.w, 12.h, 22.w, 100.h),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Explore',
                          style: context.textStyles.titleLarge?.copyWith(
                            color: context.color.onPrimary,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SwitchThemeBtn(),
                    ],
                  ),
                  SizedBox(height: 22.h),
                  Text(
                    'Stay curious. Invest with perspective.',
                    style: context.textStyles.bodySmall?.copyWith(
                      color: context.color.onSecondary,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  ExploreBitcoinFeatureCard(onTap: () => _openBitcoin(context)),
                  SizedBox(height: 22.h),
                  Text(
                    'Your crypto starter kit',
                    style: context.textStyles.titleMedium?.copyWith(
                      color: context.color.onPrimary,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  const ExploreStarterTip(
                    number: '01',
                    title: 'Think long term',
                    description: 'Price changes are part of the journey. Know your time horizon.',
                  ),
                  SizedBox(height: 14.h),
                  const ExploreStarterTip(
                    number: '02',
                    title: 'Protect your keys',
                    description: 'Keep recovery phrases private. Never share them with anyone.',
                  ),
                  SizedBox(height: 14.h),
                  const ExploreStarterTip(
                    number: '03',
                    title: 'Spread your perspective',
                    description: 'Learn about different assets before making a decision.',
                  ),
                  SizedBox(height: 18.h),
                  Text(
                    'Educational content, not investment advice.',
                    style: context.textStyles.bodySmall?.copyWith(
                      color: context.color.onSecondary,
                      fontSize: 10.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _openBitcoin(BuildContext context) {
    final marketState = context.read<MarketWatchBloc>().state;
    final bitcoin = marketState.coins
        .where((coin) => coin.id == 'bitcoin' || coin.symbol == 'btc')
        .firstOrNull;

    if (bitcoin == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Bitcoin market data is unavailable.')),
      );
      return;
    }

    MarketWatchController.navigateToCoinDetails(
      context,
      MarketWatchController.fromEntity(bitcoin),
    );
  }
}
