import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pay/entity/upi_entity.dart';
import 'package:pay/routes/app_routes.dart';
import 'package:url_launcher/url_launcher.dart';

import 'pay_state.dart';

class PayLogic extends GetxController {
  final PayState state = PayState();

  final phonePe = 'phonepe';
  static const googlePay = 'gpay';
  static const paytm = 'paytm';
  static const allUPI = 'AllUPI';

  List<String> upiLinks = [];

  @override
  onInit() {
    getOrderDetail();
  }

  /// 获取order detail
  Future<void> getOrderDetail() async {
    final uri = Uri.base;
    final upiEncoded = uri.queryParameters['upi'];
    String upi = Uri.decodeComponent(upiEncoded ?? '');

    if (upi.contains(r'\u0026')) {
      upi = upi.replaceAll(r'\u0026', '&');
    }

    Uri uriUpi = Uri.parse(upi);
    final params = uriUpi.queryParameters;
    print("this is params: $params");
    final int? type = params['type'] != null ? int.tryParse(params['type']!) : null;

    /// 将am保留小数点后两位
    final amount = double.tryParse(params['am'] ?? '0')?.toStringAsFixed(2) ?? '0.00';
    state.amount.value = amount;

    /// 克隆一份uri，修改type参数
    Map<String, String> copyParams = Map<String, String>.from(params);
    if (copyParams.containsKey('type')) {
      copyParams.remove('type');
    }
    print("this is params: $copyParams");

    String queryString = Uri(queryParameters: copyParams).query;

    Map<String, String> upiMap = {
      phonePe: "phonepe://pay?$queryString",
      paytm: "paytmmp://pay?$queryString",
      googlePay: "gpay://pay?$queryString",
    };

    final Map<int, String> typeKeyMap = {1: phonePe, 2: paytm, 3: googlePay};

    final String? targetKey = typeKeyMap[type];

    /// 将获取的upi链接转换为列表
    List<Map<String, dynamic>> list = [];

    upiMap.forEach((key, value) {
      if (targetKey == null || key == targetKey) {
        list.add({"key": key, "value": value});
      }
    });

    list.add({"key": allUPI, "value": upi});
    state.dataList.value = list;
  }

  /// upi列表
  List<UpiEntity> upiList = [
    UpiEntity(logo: 'icon_phone_pe.webp', name: "PhonePe UPI", url: ''),
    UpiEntity(logo: 'icon_pay_tm.webp', name: "Paytm", url: ''),
    UpiEntity(logo: 'icon_google.webp', name: "Google Pay", url: ''),
    UpiEntity(logo: 'icon_upi.webp', name: "All UPI Apps", url: ''),
  ];

  void changeUpi(int index) {
    state.selectIndex.value = index;
  }

  void payNow(Widget bottomSheet) {
    try {
      launchUrl(Uri.parse(state.dataList[state.selectIndex.value]['value']));
      Get.bottomSheet(bottomSheet, isDismissible: true);
      Future.delayed(const Duration(seconds: 6), () {
        if (Get.isBottomSheetOpen == true) {
          Get.back();
          Get.offNamed(Routes.payDone);
        }
      });
    } catch (e, s) {
      e.printError();
      s.printError();
    }
  }

  void backFromUpi() {
    Future.delayed(Duration(seconds: 1), () {
      if (Get.isBottomSheetOpen == true) {
        Get.back();
        Get.offNamed(Routes.payDone);
      }
    });
  }
}
