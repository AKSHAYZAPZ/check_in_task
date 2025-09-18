import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:work_meter_task/modules/bottom_nav_bar/controller/bottom_nav_controller.dart';
import 'package:work_meter_task/utils/constants/color_constants.dart';
import 'package:work_meter_task/utils/constants/image_constants.dart';

class BottomNavScreen extends StatelessWidget {
  BottomNavScreen({super.key});

  final BottomNavController controller = Get.put(BottomNavController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: ColorConstants.black,
        body: controller.pages[controller.selectedIndex.value],
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: ColorConstants.black,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            border: Border.all(
              color: ColorConstants.shadowGray,
              width: 1,
            ),
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
            child: BottomNavigationBar(
              backgroundColor: ColorConstants.black,
              currentIndex: controller.selectedIndex.value,
              onTap: controller.changeIndex,
              selectedItemColor: ColorConstants.appRed,
              unselectedItemColor: Colors.grey,
              selectedIconTheme: IconThemeData(color: ColorConstants.appRed),
              type: BottomNavigationBarType.fixed,
              items: [
                buildNavItem(AssetImages.home, "Home", 0),
                buildNavItem(AssetImages.activities, "Activities", 1),
                buildNavItem(AssetImages.jobs, "Jobs", 2),
                buildNavItem(AssetImages.notification, "Notification", 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  BottomNavigationBarItem buildNavItem(String asset, String label, int index) {
    return BottomNavigationBarItem(
      icon: Image.asset(
        asset,
        height: 20,
        width: 20,
        color: controller.selectedIndex.value == index
            ? ColorConstants.appRed
            : ColorConstants.white,
      ),
      label: label,
    );
  }
}
