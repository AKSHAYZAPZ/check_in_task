import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:work_meter_task/global/widgets/app_buttons.dart';
import 'package:work_meter_task/global/widgets/app_textformfield.dart';
import 'package:work_meter_task/modules/login/controller/login_controller.dart';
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
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Passcode',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: ColorConstants.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          const SizedBox(height: 5),
                          SizedBox(
                            width: MediaQuery.of(context).size.width * 0.65,
                            child: PinCodeTextField(
                              keyboardType: TextInputType.number,
                              autovalidateMode:
                                  AutovalidateMode.onUserInteraction,
                              appContext: context,
                              length: 4,
                              obscureText: false,
                              animationType: AnimationType.none,
                              cursorColor: ColorConstants.black,
                              validator: (value) =>
                                  Validators.passcode(value: value),
                              pinTheme: PinTheme(
                                shape: PinCodeFieldShape.box,
                                fieldHeight: 45,
                                fieldWidth: 45,
                                borderWidth: 1,
                                borderRadius: BorderRadius.circular(8),
                                activeFillColor: ColorConstants.shadowGray
                                    .withValues(alpha: 0.5),
                                inactiveFillColor: ColorConstants.shadowGray
                                    .withValues(alpha: 0.5),
                                selectedFillColor: ColorConstants.shadowGray
                                    .withValues(alpha: 0.5),
                                inactiveColor: ColorConstants.shadowGray,
                                selectedColor: ColorConstants.white,
                                activeColor: Colors.white,
                              ),
                              enableActiveFill: true,
                              controller: TextEditingController(),
                              onCompleted: (v) async {
                                loginController.passCode.value = v;
                              },
                              onChanged: (value) {},
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                              ],
                            ),
                          ),
                        ],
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
                          isLoading: loginController.isLoading.value,
                        );
                      }),
                      const SizedBox(height: 15),
                      Center(
                        child: RichText(
                          text: TextSpan(
                            text: "Don't have an account? ",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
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
