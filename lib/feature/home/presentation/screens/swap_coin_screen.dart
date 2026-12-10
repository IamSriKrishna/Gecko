import 'package:gecko/core/controller/swap_coin_controller.dart';
import 'package:gecko/core/widgets/flow_app_bar.dart';
import 'package:gecko/core/widgets/switch_theme_btn.dart';
import 'package:gecko/feature/home/presentation/widgets/swap_coin/swap_coin_bottom_bar.dart';
import 'package:gecko/feature/home/presentation/widgets/swap_coin/swap_coin_preview.dart';
import 'package:material_ui/material_ui.dart';

class SwapCoinScreen extends StatelessWidget {
  const SwapCoinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const controller = SwapCoinController();

    return Scaffold(
      appBar: FlowAppBar(title: 'Swap', action: SwitchThemeBtn()),
      body: const SafeArea(top: false, bottom: false, child: SwapCoinPreview()),
      bottomNavigationBar: SwapCoinBottomBar(
        onSimulate: () => controller.simulateSwap(context),
      ),
    );
  }
}
