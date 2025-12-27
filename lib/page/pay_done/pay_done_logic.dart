import 'package:get/get.dart';
import 'package:pay/routes/app_routes.dart';

import 'pay_done_state.dart';

class PayDoneLogic extends GetxController {
  final PayDoneState state = PayDoneState();

  void payAgain() {
    /// 替换当前页面为pay
    Get.offNamed(Routes.pay);
  }
}
