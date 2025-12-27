import 'package:flutter/material.dart';
import 'package:pay/config/const.dart';
import 'package:pay/utils/image_utils.dart';
import 'package:pay/widget/circle_animation.dart';

class LoadingAnimation extends StatelessWidget {
  const LoadingAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAnimation(
      milliseconds: 2000,
      child: getAssetsImage('icon_loading.webp', version: ImageVersion.logo, width: 40, fit: BoxFit.fitWidth),
    );
  }
}
