import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/home_options_controller.dart';
import 'package:gecko/core/common/app_image_key.dart';
import 'package:gecko/feature/home/presentation/widgets/home_option_tile.dart';
import 'package:material_ui/material_ui.dart';

class WalletActions extends StatelessWidget {
  const WalletActions({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            HomeOptionTile(
              title: 'Add Money',
              image: AppImageKey.add,
              onTap: () => HomeOptionsController.openAddMoney(context),
            ),
            HomeOptionTile(
              title: 'Send',
              image: AppImageKey.send,
              onTap: () => HomeOptionsController.openSendCrypto(context),
            ),
            HomeOptionTile(
              title: 'Swap',
              image: AppImageKey.swap,
              onTap: () => HomeOptionsController.openSwapCoin(context),
            ),
          ],
        ),
      ),
    );
  }
}
