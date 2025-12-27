import 'package:get/get.dart';
import 'package:pay/page/pay/pay_binding.dart';
import 'package:pay/page/pay/pay_logic.dart';
import 'package:pay/page/pay_done/pay_done_binding.dart';
import 'package:pay/page/pay_done/pay_done_logic.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    PayBinding().dependencies();
    Get.put(PayDoneLogic());
  }
}
