import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:work_meter_task/global/shared_preference.dart';
import 'package:work_meter_task/global/user_data.dart';
import 'package:work_meter_task/routes/app_routes.dart';
import 'package:work_meter_task/utils/constants/color_constants.dart';

class HomeController extends GetxController {
  final formKey = GlobalKey<FormState>();
  String todayDate = DateFormat('EEEE d MMMM, y').format(DateTime.now());
  RxString selectedProject = ''.obs;
  RxString selectedGate = ''.obs;
  RxString selectedWorkType = ''.obs;
  RxBool isLoading = false.obs;
  RxString workTypeError = ''.obs;
  RxBool isCheckedIn = false.obs;
  RxString animatedText = "".obs;
  // String fullText = "Hey Jose";
  RxInt workingSeconds = 0.obs;
  Timer? _timer;

  final List<String> projects = [
    "Project A",
    "Project B",
    "Project C",
  ];

  final List<String> gates = [
    "Gate 1",
    "Gate 2",
    "Gate 3",
  ];
  final List<String> workTypes = ["Budget", "Issues"];

  @override
  void onInit() {
    super.onInit();
    animateText();
  }

  void animateText() async {
    String filenames =" $firstName $lastName";
    for (int i = 0; i <= filenames.length; i++) {
      animatedText.value = filenames.substring(0, i);
      await Future.delayed(const Duration(milliseconds: 300));
    }
  }

  void checkIn() async {
    try {
      isLoading.value = true;
      workTypeError.value = '';

      if (selectedWorkType.value.isEmpty) {
        workTypeError.value = 'Please select a work type';
      }

      if (!formKey.currentState!.validate() || workTypeError.value.isNotEmpty) {
        return;
      }
      await Future.delayed(Duration(seconds: 2));
      startWorkingHours();
      isCheckedIn.value = true;
      Get.back();

      Get.snackbar(
        'Success',
        'Check-in successful',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: ColorConstants.green,
        colorText: ColorConstants.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: ColorConstants.green,
        colorText: ColorConstants.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  checkOut()async{
    stopWorkingHours();
    isCheckedIn.value = false;
    Get.back();
  }

  void logout() async {
    try {
      isLoading.value = true;
      await Future.delayed(const Duration(seconds: 2));
      stopWorkingHours();
      isCheckedIn.value = false;
      CommonFunction.addDataToSharedPreferences('Logout', 'logout');
      Get.offAllNamed(AppRoute.login);
      Get.snackbar(
        'Success',
        'Check-out successful',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: ColorConstants.green,
        colorText: ColorConstants.white,
      );
    } catch (e) {
      Get.snackbar(
        'Error',
        'Something went wrong',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: ColorConstants.green,
        colorText: ColorConstants.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void startWorkingHours() {
    _timer?.cancel();
    workingSeconds.value = 0;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      workingSeconds.value++;
    });
  }

  void stopWorkingHours() {
    _timer?.cancel();
    workingSeconds.value = 0;
  }

  String get formattedWorkingTime {
    final hours = workingSeconds.value ~/ 3600;
    final minutes = (workingSeconds.value % 3600) ~/ 60;
    final seconds = workingSeconds.value % 60;
    return "${hours.toString().padLeft(2, '0')}:"
        "${minutes.toString().padLeft(2, '0')}:"
        "${seconds.toString().padLeft(2, '0')} Hrs";
  }
}
