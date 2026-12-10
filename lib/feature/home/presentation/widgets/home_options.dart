import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/common/app_image_key.dart';
import 'package:gecko/core/controller/home_options_controller.dart';
import 'package:gecko/feature/home/presentation/widgets/home_option_tile.dart';
import 'package:hint_kit/hint_kit.dart';

class HomeOptions extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            HintTarget(
              tour: 'onboarding',
              order: 4,
              title: 'Add money',
              description: 'Add funds to your wallet balance from here.',
              child: HomeOptionTile(
                title: "Add Money",
                image: AppImageKey.add,
                onTap: () => HomeOptionsController.openAddMoney(context),
              ),
            ),
            HintTarget(
              tour: 'onboarding',
              order: 5,
              title: 'Send money',
              description: 'Send crypto to another wallet from this shortcut.',
              child: HomeOptionTile(
                title: "Send",
                image: AppImageKey.send,
                onTap: () => HomeOptionsController.openSendCrypto(context),
              ),
            ),
            HintTarget(
              tour: 'onboarding',
              order: 6,
              title: 'Swap crypto',
              description: 'Exchange one cryptocurrency for another here.',
              child: HomeOptionTile(
                title: "Swap",
                image: AppImageKey.swap,
                onTap: () => HomeOptionsController.openSwapCoin(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
