import 'package:get/get.dart';
import 'package:pay/page/pay/pay_binding.dart';
import 'package:pay/page/pay/pay_view.dart';
import 'package:pay/page/pay_done/pay_done_view.dart';
import 'package:pay/routes/app_routes.dart';

class AppPages {
  static List<GetPage> getPages() {
    return _pages;
  }

  static final _pages = <GetPage>[
    GetPage(name: Routes.pay, page: () => PayPage(), binding: PayBinding()),
    GetPage(name: Routes.payDone, page: () => PayDonePage(), binding: PayBinding()),
  ];
}
