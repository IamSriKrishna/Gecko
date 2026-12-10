import 'package:gecko/core/router/route_key.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class HomeOptionsController {
  HomeOptionsController._();

  static void openAddMoney(BuildContext context) {
    context.pushNamed(RouteKey.addMoney);
  }

  static void openSendCrypto(BuildContext context) {
    context.pushNamed(RouteKey.sendCrypto);
  }

  static void openSwapCoin(BuildContext context) {
    context.pushNamed(RouteKey.swapCoin);
  }
}
