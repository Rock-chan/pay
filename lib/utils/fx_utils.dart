import 'package:flutter/material.dart';

class FxScaler extends StatelessWidget {
  final Widget child;
  static const double baseWidth = 375;
  static const double baseHeight = 667;

  const FxScaler({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);

    // 计算宽度缩放比
    double scaleWidth = mq.size.width / baseWidth;
    double scaleHeight = mq.size.height / baseHeight;

    // 这里使用宽度适配为主，也可以选择高度适配
    double scale = scaleWidth;

    return MediaQuery(data: mq.copyWith(size: Size(mq.size.width / scale, mq.size.height / scale)), child: child);
  }
}
