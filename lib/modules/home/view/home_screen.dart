import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:work_meter_task/global/user_data.dart';
import 'package:work_meter_task/global/widgets/app_buttons.dart';
import 'package:work_meter_task/modules/home/controller/home_controller.dart';
import 'package:work_meter_task/utils/constants/color_constants.dart';

import '../../../utils/constants/image_constants.dart';
import '../checkin_dialog.dart';
import '../checkout_dialog.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final HomeController homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10),
                  ),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Colors.white, ColorConstants.liteRed],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(Icons.menu, color: ColorConstants.grey),
                          GestureDetector(
                            onTap: () {
                              Get.dialog(
                                CheckoutDialog(
                                  title: 'Logout',
                                  subTitle: 'Are you sure you want to Logout?',
                                  action: () {
                                    homeController.logout();
                                  },
                                ),
                                barrierDismissible: false,
                              );
                            },
                            child: Icon(
                              Icons.file_download_outlined,
                              color: ColorConstants.grey,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Obx(() {
                                return Text(
                                  homeController.animatedText.value,
                                  style: TextStyle(
                                    color: ColorConstants.grey,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                );
                              }),
                              Text(
                                homeController.todayDate,
                                style: TextStyle(
                                  color: ColorConstants.grey,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          CircleAvatar(
                            backgroundColor: ColorConstants.white,
                            radius: 20,
                            backgroundImage: NetworkImage(image!),
                          ),
                        ],
                      ),
                      SizedBox(height: 25),
                      Container(
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: ColorConstants.grey,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Column(
                            children: [
                              Text(
                                'Working hours',
                                style: TextStyle(
                                  color: ColorConstants.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Obx(() {
                                return Text(
                                  homeController.formattedWorkingTime,
                                  style: TextStyle(
                                    color: ColorConstants.white,
                                    fontSize: 30,
                                    fontWeight: FontWeight.w400,
                                  ),
                                );
                              }),
                              SizedBox(height: 15),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      Obx(() {
                        if (homeController.isCheckedIn.value) {
                          return AppButton(
                            text: " Check Out",
                            color: ColorConstants.appRed,
                            onTap: () {
                              print('taped here');
                              Get.dialog(
                                CheckoutDialog(
                                  title: 'Check Out',
                                  subTitle: 'Are you sure you want to Check-out?',
                                  action: () {
                                    homeController.checkOut();
                                  },
                                ),
                                barrierDismissible: false,
                              );
                            },
                          );
                        } else {
                          return AppButton(
                            color: ColorConstants.green,
                            text: 'Manual Check-in',
                            onTap: () {
                              Get.dialog(
                                CheckInDialog(),
                                barrierDismissible: false,
                              );
                            },
                          );
                        }
                      }),
                      SizedBox(height: 90),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
