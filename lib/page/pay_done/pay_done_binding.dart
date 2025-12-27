import 'package:get/get.dart';

import 'pay_done_logic.dart';

class PayDoneBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PayDoneLogic());
  }
}
