import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:work_meter_task/global/widgets/app_buttons.dart';
import 'package:work_meter_task/global/widgets/app_textformfield.dart';
import 'package:work_meter_task/modules/login/controller/login_controller.dart';
import 'package:work_meter_task/routes/app_routes.dart';
import 'package:work_meter_task/utils/constants/color_constants.dart';

import '../../../utils/validator/validators.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  LoginController loginController = Get.put(LoginController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorConstants.black,
      appBar: AppBar(backgroundColor: ColorConstants.black),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Login',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: ColorConstants.appRed,
                  fontSize: 30,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Welcome back to your account',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: ColorConstants.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 55),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: Form(
                  key: loginController.formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Phone number',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: ColorConstants.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const SizedBox(height: 5),
                      AppTextFormField(
                        controller: loginController.phone,
                        hintText: 'Phone Number or Username',
                        validator: (v) => Validators.phoneOrUsername(value: v),
                      ),
                      const SizedBox(height: 25),

                      Obx(
                      () {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Password',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: ColorConstants.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                              const SizedBox(height: 5),
                              TextFormField(
                                obscureText: loginController.textVisible.value,
                                controller: loginController.passCode,
                                autovalidateMode:
                                    AutovalidateMode.onUserInteraction,
                                style: TextStyle(color: ColorConstants.white),
                                decoration: InputDecoration(

                                  suffixIcon: IconButton(onPressed: () {
                                    loginController.visiblePass();
                                  }, icon:  loginController.textVisible.value
                                      ?
                                     Icon(Icons.remove_red_eye_outlined)
                                    : Icon(Icons.visibility_off_outlined)) ,

                                  filled: true,
                                  fillColor: ColorConstants.shadowGray.withValues(
                                    alpha: 0.5,
                                  ),
                                  hintText: 'Password',
                                  hintStyle: TextStyle(color: ColorConstants.grey),
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: ColorConstants.shadowGray,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: ColorConstants.white,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  border: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: ColorConstants.shadowGray,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  contentPadding: const EdgeInsets.all(12),
                                ),
                              ),
                            ],
                          );
                        }
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Obx(
                                () => Checkbox(
                                  value: loginController.rememberMe.value,
                                  onChanged: (value) {
                                    loginController.rememberMe.value =
                                        value ?? false;
                                  },
                                  activeColor: ColorConstants.appRed,
                                ),
                              ),
                              Text(
                                "Remember me",
                                style: TextStyle(
                                  color: ColorConstants.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            'Forgot Password?',
                            style: TextStyle(color: ColorConstants.appRed),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Obx(() {
                        return AppButton(
                          text: 'Login',
                          onTap: () => loginController.login(),
                          // onTap: () =>   Get.offAllNamed(
                          //   AppRoute.bottomNav,
                          // ),
                          isLoading: loginController.isLoading.value,
                        );
                      }),
                      const SizedBox(height: 15),
                      Center(
                        child: RichText(
                          text: TextSpan(
                            text: "Don't have an account? ",
                            style: TextStyle(color: Colors.white, fontSize: 12),
                            children: [
                              TextSpan(
                                text: "Register",
                                style: TextStyle(
                                  color: ColorConstants.appRed,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 25),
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
