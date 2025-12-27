import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pay/config/config.dart';
import 'package:pay/config/const.dart';
import 'package:pay/utils/image_utils.dart';

import 'pay_done_logic.dart';

class PayDonePage extends StatelessWidget {
  PayDonePage({super.key});

  final logic = Get.find<PayDoneLogic>();
  final state = Get.find<PayDoneLogic>().state;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Color(0xffECF1F5),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Stack(
                  children: [getAssetsImage('bg.webp', width: double.infinity, fit: BoxFit.fill), _buildContent()],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent() {
    return Column(
      children: [
        SizedBox(height: 100.0),
        _buildEndArea(),
        Spacer(),
        _buildTips(),
        SizedBox(height: 10.0),
        _buildButton(),
        SizedBox(height: 130.0),
      ],
    );
  }

  Widget _buildEndArea() {
    return Container(
      height: 310.0,
      margin: EdgeInsets.symmetric(horizontal: 12.0),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10.0)),
      child: Column(
        children: [
          SizedBox(height: 30.0),
          getAssetsImage('icon_end.webp', width: 100, fit: BoxFit.fitWidth, version: ImageVersion.logo),
          SizedBox(height: 25.0),
          Text(
            "Payment End!",
            style: TextStyle(
              fontSize: 25,
              color: Color(0xff24c278),
              fontWeight: FontWeight.bold,
              fontFamily: 'DINBold',
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 23.0),
            child: Text(
              "lf the payment exceeds 6s,it willautomatically jump to this interface. lf the payment is successful, please return to thegame. lf it falls, please click the 'Pay Again' button to try again.",
              style: TextStyle(fontSize: 13, color: Color(0xff24c278), height: 1.4, fontFamily: 'DINBold'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTips() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 35.0),
      child: Text(
        "If the payment falls, please click the 'Pay Again' button to pay again~",
        style: TextStyle(fontSize: 13.0, color: Color(0xff24c278), fontFamily: 'DINBold'),
      ),
    );
  }

  Widget _buildButton() {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        logic.payAgain();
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
          "Pay Again",
          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
