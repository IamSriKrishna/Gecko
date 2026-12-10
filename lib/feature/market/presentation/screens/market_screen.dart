import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/widgets/custom_appbar.dart';
import 'package:gecko/feature/market/presentation/widgets/market_asset_list.dart';
import 'package:gecko/feature/market/presentation/widgets/market_data_note.dart';
import 'package:gecko/feature/market/presentation/widgets/market_header.dart';
import 'package:gecko/feature/market/presentation/widgets/market_overview_section.dart';
import 'package:material_ui/material_ui.dart';

class MarketScreen extends StatelessWidget {
  const MarketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          const CustomAppbar(title: "Market"),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(20.w, 0.h, 20.w, 104.h),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 20.h),
                  const MarketOverviewSection(),
                  SizedBox(height: 26.h),
                  const MarketAssetList(),
                  SizedBox(height: 14.h),
                  const MarketDataNote(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
