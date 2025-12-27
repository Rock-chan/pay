import 'package:get/get.dart';
import 'package:pay/entity/data_entity.dart';

class PayState {
  /// 倒计时
  var flag = false.obs;

  /// 选中的索引
  var selectIndex = 0.obs;

  var dataList = <Map<String, dynamic>>[].obs;

  var amount = "".obs;
}
