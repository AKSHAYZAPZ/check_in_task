import 'package:get/get.dart';
import 'package:work_meter_task/modules/bottom_nav_bar/view/bottom_nav_screen.dart';
import 'package:work_meter_task/modules/login/view/login_screen.dart';

import 'app_routes.dart';

class AppPages {
  static List<GetPage> appPages = <GetPage>[
    GetPage(
      name: AppRoute.login,
      page: () => LoginScreen(),
      transition: Transition.fadeIn,
      transitionDuration: Duration(milliseconds: 400),
    ),
    GetPage(
      name: AppRoute.bottomNav,
      page: () => BottomNavScreen(),
      transition: Transition.rightToLeftWithFade,
      transitionDuration: Duration(milliseconds: 500),
    ),
  ];
}
