import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/send_crypto_controller.dart';
import 'package:gecko/core/widgets/flow_app_bar.dart';
import 'package:gecko/core/widgets/switch_theme_btn.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_state.dart';
import 'package:gecko/feature/home/presentation/widgets/demo_recipient_card.dart';
import 'package:gecko/feature/home/presentation/widgets/send_crypto/send_crypto_amount_card.dart';
import 'package:gecko/feature/home/presentation/widgets/send_crypto/send_crypto_bottom_bar.dart';
import 'package:gecko/feature/home/presentation/widgets/send_crypto/send_crypto_intro.dart';
import 'package:gecko/feature/home/presentation/widgets/send_crypto/send_crypto_summary.dart';
import 'package:material_ui/material_ui.dart';

class SendCryptoScreen extends StatefulWidget {
  const SendCryptoScreen({super.key});

  @override
  State<SendCryptoScreen> createState() => _SendCryptoScreenState();
}

class _SendCryptoScreenState extends State<SendCryptoScreen> {
  final _controller = SendCryptoController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DashboardBloc, DashboardState>(
      listenWhen: _controller.shouldListenToWalletUpdate,
      listener: _controller.handleWalletUpdate,
      child: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) => Scaffold(
          appBar: FlowAppBar(title: 'Send', action: SwitchThemeBtn()),
          body: SafeArea(
            bottom: false,
            child: BlocBuilder<DashboardBloc, DashboardState>(
              builder: (context, state) => SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 28.h),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: Form(
                      key: _controller.formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SendCryptoIntro(),
                          SizedBox(height: 22.h),
                          SendCryptoAmountCard(
                            controller: _controller.amountController,
                            amount: _controller.amount,
                            balance: state.balance,
                            quickAmounts: SendCryptoController.quickAmounts,
                            onChanged: _controller.amountChanged,
                            validateAmount: (balance) =>
                                (value) =>
                                    _controller.validateAmount(value, balance),
                            onQuickAmountSelected:
                                _controller.selectQuickAmount,
                          ),
                          SizedBox(height: 18.h),
                          const DemoRecipientCard(),
                          SizedBox(height: 18.h),
                          SendCryptoSummary(
                            amount: _controller.amount,
                            balanceAfter: _controller.balanceAfterTransfer(
                              state.balance,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          bottomNavigationBar: BlocBuilder<DashboardBloc, DashboardState>(
            builder: (context, state) => SendCryptoBottomBar(
              amount: _controller.amount,
              isSaving: state.walletUpdateStatus == WalletUpdateStatus.saving,
              onSubmit: () =>
                  _controller.submitTransfer(context, state.balance),
            ),
          ),
        ),
      ),
    );
  }
}
