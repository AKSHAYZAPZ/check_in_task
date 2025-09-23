import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../global/widgets/app_buttons.dart';
import '../../utils/constants/color_constants.dart';
import 'controller/home_controller.dart';

class CheckoutDialog extends StatelessWidget {
  final HomeController homeController = Get.find<HomeController>();

  CheckoutDialog({super.key, required this.title, required this.subTitle, this.action});

  final String title;
  final String subTitle;
  final void Function()? action;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: ColorConstants.black,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: Icon(
                  Icons.arrow_back_ios,
                  size: 18,
                  color: ColorConstants.white,
                ),
              ),
            ),
            Text(
              title,
              style: TextStyle(
                color: ColorConstants.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 20),
            Text(
              subTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: ColorConstants.white,
                fontSize: 16,
              ),
            ),
            SizedBox(height: 20),
            Obx(() {
              return AppButton(
                text: 'Check-out',
                onTap: () {
                 action!();
                },
                isLoading: homeController.isLoading.value,
              );
            }),
          ],
        ),
      ),
    );
  }
}
