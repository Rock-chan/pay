import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pay/config/config.dart';
import 'package:pay/config/const.dart';
import 'package:pay/entity/upiEnum.dart';
import 'package:pay/entity/upi_entity.dart';
import 'package:pay/utils/image_utils.dart';
import 'package:pay/widget/loading_widget.dart';

import 'pay_logic.dart';

class PayPage extends StatefulWidget {
  const PayPage({super.key});

  @override
  State<PayPage> createState() => _PayPageState();
}

class _PayPageState extends State<PayPage> with WidgetsBindingObserver {
  final logic = Get.find<PayLogic>();
  final state = Get.find<PayLogic>().state;

  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    super.initState();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      logic.backFromUpi();
    }
    super.didChangeAppLifecycleState(state);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 375,
      color: Colors.red,
      child: Material(
        color: Color(0xffECF1F5),
        child: Stack(
          children: [
            getAssetsImage('bg.webp', width: double.infinity, fit: BoxFit.fill),
            Scaffold(
              backgroundColor: Colors.transparent,
              body: Padding(
                padding: const EdgeInsets.only(top: 30.0),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minHeight: constraints.maxHeight),
                        child: IntrinsicHeight(
                          child: Column(
                            children: [
                              _buildAmount(),
                              _buildSelectText(),
                              _buildUpi(),
                              Spacer(),
                              _buildPayButton(),
                              SizedBox(height: 40),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmount() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          "₹",
          style: TextStyle(fontSize: 45, fontWeight: FontWeight.w900, fontFamily: 'DINBold', color: Colors.white),
        ),
        SizedBox(width: 10),
        Obx(() {
          return Text(
            state.amount.value,
            style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold, fontFamily: 'DINBold', color: Colors.white),
          );
        }),
      ],
    );
  }

  Widget _buildSelectText() {
    return Container(
      margin: EdgeInsets.only(top: 30, left: 12, right: 12),
      alignment: Alignment.centerLeft,
      child: Text(
        "Select UPI App: ",
        style: TextStyle(color: Colors.white, fontSize: 15, fontFamily: 'SourceSans3', fontWeight: FontWeight.w400),
      ),
    );
  }

  Widget _buildUpi() {
    return Obx(() {
      return Column(
        children: [...state.dataList.value.asMap().entries.map((item) => _buildUpiItem(item.key, item.value))],
      );
    });
  }

  Widget _buildUpiItem(int index, Map<String, dynamic> map) {
    UpiEntity entity;
    final type = UpiEnum.fromKey(map['key']);
    switch (type) {
      case UpiEnum.phonePe:
        entity = UpiEntity(logo: 'icon_phone_pe.webp', name: "PhonePe UPI", url: map['value']);
        break;
      case UpiEnum.paytm:
        entity = UpiEntity(logo: 'icon_pay_tm.webp', name: "Paytm", url: map['value']);
        break;
      case UpiEnum.googlePay:
        entity = UpiEntity(logo: 'icon_google.webp', name: "Google Pay", url: map['value']);
        break;
      case UpiEnum.allUPI:
        entity = UpiEntity(logo: 'icon_upi.webp', name: "All UPI Apps", url: map['value']);
        break;
      default:
        entity = UpiEntity(logo: '', name: "", url: '');
    }
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        logic.changeUpi(index);
      },
      child: Obx(() {
        return Container(
          padding: EdgeInsets.only(left: 20),
          margin: EdgeInsets.only(top: 10, left: 12, right: 12),
          height: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(
              color: state.selectIndex.value == index ? Color(0xff24C278) : Colors.transparent,
              width: 2,
            ),
          ),
          child: Stack(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    getAssetsImage(entity.logo ?? '', version: ImageVersion.logo, width: 30, height: 30),
                    SizedBox(width: 15),
                    Text(entity.name ?? '', style: TextStyle(fontSize: 16, color: Color(0xff3D3D3D))),
                  ],
                ),
              ),
              state.selectIndex.value == index
                  ? Align(
                    alignment: Alignment.topRight,
                    child: getAssetsImage('icon_get.webp', version: ImageVersion.logo, width: 20, height: 20),
                  )
                  : SizedBox(),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildPayButton() {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        logic.payNow(_buildBottomSheet());
      },
      child: Container(
        margin: EdgeInsets.all(12),
        width: Config.baseWidth,
        height: 50,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40.0),
          gradient: LinearGradient(
            colors: [Color(0xff56ccf2), Color(0xff2f80ed)],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: Text(
          "Pay Now",
          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildBottomSheet() {
    return Container(
      width: Config.baseWidth,
      height: 200,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Confirming your payment, please wait...", style: TextStyle(color: Colors.black, fontSize: 18)),
          SizedBox(height: 40),
          LoadingAnimation(),
        ],
      ),
    );
  }
}
