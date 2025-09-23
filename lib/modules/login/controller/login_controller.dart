import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:work_meter_task/data/services/api_services.dart';
import 'package:work_meter_task/global/shared_preference.dart';
import 'package:work_meter_task/global/user_data.dart';
import 'package:work_meter_task/modules/login/model/login_model.dart';
import 'package:work_meter_task/routes/app_routes.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final phone = TextEditingController();
  final passCode = TextEditingController();
  RxBool isLoading = false.obs;
  RxBool rememberMe = false.obs, textVisible = false.obs;
  LoginModel? loginModel;

  visiblePass() {
    textVisible.value = !textVisible.value;
  }

  void login() async {
    if (formKey.currentState?.validate() ?? false) {
      isLoading.value = true;
      var data = await ApiServices.signIn(phone.text, passCode.text);
      if (data != null) {
        loginModel = LoginModel.fromJson(data);
        firstName = loginModel!.firstName;
        lastName = loginModel!.lastName;
        image = loginModel!.image;
        CommonFunction.addDataToSharedPreferences('firstName', loginModel!.firstName);
        CommonFunction.addDataToSharedPreferences('lastName', loginModel!.lastName);
        CommonFunction.addDataToSharedPreferences('image', loginModel!.image);
        // print('******');
        // print(firstName);
        // print(lastName);
        // print(image);
        Get.offAllNamed(AppRoute.bottomNav);
        isLoading.value = false;
      }
    }
  }

  @override
  void onClose() {
    phone.dispose();
    super.onClose();
  }
}
