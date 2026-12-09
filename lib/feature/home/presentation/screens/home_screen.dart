import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/widgets/custom_appbar.dart';
import 'package:gecko/core/widgets/widget_space.dart';
import 'package:gecko/feature/home/presentation/widgets/home_options.dart';
import 'package:gecko/feature/home/presentation/widgets/home_wallet_card.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            CustomAppbar(isSubTitle: true),
            const HomeWalletCard(amount: 100),
            WidgetSpace(isSliver: true, height: 18.h),
            HomeOptions(),
          ],
        ),
      ),
    );
  }
}
