import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gecko/core/controller/add_money_controller.dart';
import 'package:gecko/core/widgets/flow_app_bar.dart';
import 'package:gecko/core/widgets/switch_theme_btn.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_bloc.dart';
import 'package:gecko/feature/home/presentation/bloc/dashboard_state.dart';
import 'package:gecko/feature/home/presentation/widgets/add_money/add_money_amount_card.dart';
import 'package:gecko/feature/home/presentation/widgets/add_money/add_money_bottom_bar.dart';
import 'package:gecko/feature/home/presentation/widgets/add_money/add_money_intro.dart';
import 'package:gecko/feature/home/presentation/widgets/add_money/add_money_payment_method.dart';
import 'package:gecko/feature/home/presentation/widgets/add_money/add_money_summary.dart';
import 'package:material_ui/material_ui.dart';

class AddMoneyScreen extends StatefulWidget {
  const AddMoneyScreen({super.key});

  @override
  State<AddMoneyScreen> createState() => _AddMoneyScreenState();
}

class _AddMoneyScreenState extends State<AddMoneyScreen> {
  final _controller = AddMoneyController();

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
          appBar: FlowAppBar(title: 'Add money', action: SwitchThemeBtn()),
          body: SafeArea(
            bottom: false,
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 28.h),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Form(
                    key: _controller.formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const AddMoneyIntro(),
                        SizedBox(height: 24.h),
                        AddMoneyAmountCard(
                          controller: _controller.amountController,
                          amount: _controller.amount,
                          quickAmounts: AddMoneyController.quickAmounts,
                          onChanged: _controller.amountChanged,
                          validateAmount: _controller.validateAmount,
                          onQuickAmountSelected: _controller.selectQuickAmount,
                        ),
                        SizedBox(height: 18.h),
                        const AddMoneyPaymentMethod(),
                        SizedBox(height: 18.h),
                        AddMoneySummary(amount: _controller.amount),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          bottomNavigationBar: BlocBuilder<DashboardBloc, DashboardState>(
            builder: (context, state) => AddMoneyBottomBar(
              amount: _controller.amount,
              isSaving: state.walletUpdateStatus == WalletUpdateStatus.saving,
              onSubmit: () => _controller.submitDeposit(context),
            ),
          ),
        ),
      ),
    );
  }
}
