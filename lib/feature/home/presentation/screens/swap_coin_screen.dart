import 'package:gecko/core/controller/swap_coin_controller.dart';
import 'package:gecko/core/widgets/app_snackbar.dart';
import 'package:gecko/core/widgets/flow_app_bar.dart';
import 'package:gecko/core/widgets/switch_theme_btn.dart';
import 'package:gecko/feature/home/presentation/widgets/swap_coin/swap_coin_bottom_bar.dart';
import 'package:gecko/feature/home/presentation/widgets/swap_coin/swap_coin_preview.dart';
import 'package:material_ui/material_ui.dart';

class SwapCoinScreen extends StatefulWidget {
  const SwapCoinScreen({super.key});

  @override
  State<SwapCoinScreen> createState() => _SwapCoinScreenState();
}

class _SwapCoinScreenState extends State<SwapCoinScreen> {
  final _controller = SwapCoinController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submitSwap() async {
    final success = await _controller.submit(context);
    if (!mounted || !success) return;
    AppSnackBar.show(
      context,
      message: 'Swap completed successfully.',
      type: AppSnackBarType.success,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) => Scaffold(
        appBar: FlowAppBar(title: 'Swap', action: SwitchThemeBtn()),
        body: SafeArea(
          top: false,
          bottom: false,
          child: SwapCoinPreview(controller: _controller),
        ),
        bottomNavigationBar: SwapCoinBottomBar(
          actionLabel: _controller.actionLabel,
          isEnabled: _controller.canSwap,
          isSubmitting: _controller.isSubmitting,
          onSwap: _submitSwap,
        ),
      ),
    );
  }
}
