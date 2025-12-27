import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

// import 'package:flutter_rock_ui/widget_flutter_binding/screen_adapter_binding.dart';
// import 'package:flutter_rock_ui/widget_flutter_binding/ui_blueprints_rectangle.dart';
import 'package:get/get.dart';
import 'package:pay/app/app_bindings.dart';
import 'package:pay/routes/app_pages.dart';
import 'package:pay/routes/app_routes.dart';
import 'package:pay/utils/fx_utils.dart';

import 'config/config.dart';

// var uiSize = const BlueprintsRectangle(Config.baseWidth, Config.baseHeight);

void main() {
  realRunApp();
}

void realRunApp() {
  runZonedGuarded<Future<void>>(
    () async {
      debugPaintSizeEnabled = false;

      /// 屏幕适配&&powerImage
      // if (!kIsWeb) {
      // FxWidgetsFlutterBinding.ensureInitialized(uiBlueprints: uiSize);
      // runApp(MyApp());
      // } else {
      runApp(FxScaler(child: MyApp()));
      // }

      // CustomRequest.init(Config.envMap, Const.deviceEnvironment);

      // await initEnv();

      runApp(FxScaler(child: MyApp()));

      setSystemUI();
    },
    (e, s) {
      e.printError();
      s.printError();
    },
  );
}

void setSystemUI() {
  if (GetPlatform.isAndroid) {
    /// 实现沉浸式状态栏
    SystemUiOverlayStyle systemUiOverlayStyle = const SystemUiOverlayStyle(statusBarColor: Colors.transparent);
    SystemChrome.setSystemUIOverlayStyle(systemUiOverlayStyle);
  } else if (GetPlatform.isIOS) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
  }

  ///防止UI随着手机的旋转而在横竖屏间切换
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom]);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // theme: _brightness == Brightness.light ? LightTheme.lightTheme : DarkTheme.darkTheme,
      theme: ThemeData(fontFamily: 'SourceSans3'),
      getPages: AppPages.getPages(),
      // initialRoute: widget.isLogin ? Routes.main : Routes.initial,
      initialRoute: Routes.pay,
      initialBinding: AppBinding(),
      defaultTransition: Transition.fade,
      // builder: FxTransitionBuilder(builder: null),
      onInit: () {},
    );
  }
}
