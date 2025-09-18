import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:work_meter_task/routes/app_routes.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final phone = TextEditingController();
  RxString passCode = "".obs;
  RxBool isLoading = false.obs;
  RxBool rememberMe = false.obs;

  void login() async {
    if (formKey.currentState?.validate() ?? false) {
      isLoading.value = true;
      await Future.delayed(Duration(seconds: 2));
      Get.offAllNamed(
        AppRoute.bottomNav,
      );
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    phone.dispose();
    super.onClose();
  }
}
