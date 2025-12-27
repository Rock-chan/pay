import 'package:flutter/material.dart';
import 'package:pay/config/const.dart';

/// 加载assets图片
Widget getAssetsImage(
  String imgName, {
  double? width,
  double? height,
  BoxFit? fit,
  Color? color,
  double radius = 0,
  String? version,
  AlignmentGeometry alignment = Alignment.center,
}) {
  if (radius > 0) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: Image.asset(
        version != null ? '${Const.defaultImagePath}$version/$imgName' : Const.defaultImagePath + imgName,
        width: width,
        height: height,
        fit: fit,
        color: color,
        alignment: alignment,
      ),
    );
  }
  return Image.asset(
    version != null ? '${Const.defaultImagePath}$version/$imgName' : Const.defaultImagePath + imgName,
    width: width,
    height: height,
    fit: fit,
    alignment: alignment,
    color: color,
  );
}

/// 加载网络图片
// Widget getNetworkImage({
//   required String imgUrl,
//   double width = 171,
//   double radius = 10,
//   double maxHeight = 300,
//   BorderRadius? borderRadius,
// }) {
//   return Container(
//     constraints: BoxConstraints(maxHeight: maxHeight),
//     width: width,
//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.circular(radius),
//     ),
//     child: ClipRRect(
//       borderRadius: borderRadius ?? BorderRadius.circular(radius),
//       child: CachedNetworkImage(
//         placeholder: (_, string) {
//           return const SizedBox();
//         },
//         filterQuality: FilterQuality.high,
//         cacheKey: imgUrl,
//         imageUrl: imgUrl,
//         width: width,
//         fit: BoxFit.fitWidth,
//         memCacheWidth: 1000,
//         errorWidget: (context, url, error) => Container(
//           width: width,
//           height: width,
//           decoration: const BoxDecoration(color: ffD9D9D9),
//           child: Icon(Icons.error, size: width / 4),
//         ),
//       ),
//     ),
//   );
// }
