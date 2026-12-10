import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/market_watch_controller.dart';
import 'package:gecko/core/widgets/custom_appbar.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/market_watch_state.dart';
import 'package:gecko/feature/home/presentation/models/home_market_watch_models.dart';
import 'package:gecko/feature/home/presentation/data/home_market_watch_sample_data.dart';
import 'package:gecko/feature/home/presentation/widgets/market_watch/market_watch_category_section.dart';
import 'package:material_ui/material_ui.dart';

class MarketWatchScreen extends StatelessWidget {
  final List<HomeMarketWatchCategory> categories;

  const MarketWatchScreen({
    super.key,
    this.categories = defaultHomeMarketWatchCategories,
  });

  @override
  Widget build(BuildContext context) {
    final controller = MarketWatchController(categories: categories);
    return BlocBuilder<MarketWatchBloc, MarketWatchState>(
      builder: (context, state) {
        final visibleCategories = controller.visibleCategories(state);

        return Scaffold(
          body: SafeArea(
            bottom: false,
            child: CustomScrollView(
              slivers: [
                const CustomAppbar(title: 'Market watch'),
                for (final category in visibleCategories)
                  MarketWatchCategorySection(
                    category: category,
                    onCoinTap: (coin) =>
                        controller.openCoinDetails(context, coin),
                  ),
                SliverToBoxAdapter(child: SizedBox(height: 24.h)),
              ],
            ),
          ),
        );
      },
    );
  }
}
