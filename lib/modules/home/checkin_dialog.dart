import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../global/widgets/app_buttons.dart';
import '../../global/widgets/app_dropdown.dart';
import '../../utils/constants/color_constants.dart';
import '../../utils/constants/image_constants.dart';
import '../../utils/validator/validators.dart';
import 'controller/home_controller.dart';

class CheckInDialog extends StatelessWidget {
  final HomeController homeController = Get.find<HomeController>();

  CheckInDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: ColorConstants.black,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: SingleChildScrollView(
          child: Form(
            key: homeController.formKey,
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
                    ),
                  ),
                ),
                Text(
                  'Check-in ',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: ColorConstants.white,
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Select Check-in Type',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: ColorConstants.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 18),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      width: 1,
                      color: ColorConstants.shadowGray,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      children: [
                        SizedBox(height: 12),
                        Container(
                          width: 118,
                          height: 107,
                          decoration: BoxDecoration(
                            border: Border.all(
                              width: 0.8,
                              color: ColorConstants.white,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: 34,
                                width: 28,
                                child: Image.asset(AssetImages.workerImg),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Worker',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: ColorConstants.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 12),
                        AppDropDown(
                          selectedValue: homeController.selectedProject,
                          options: homeController.projects,
                          label: 'Projects',
                          validator: (value) => Validators.empty(value: value),
                        ),
                        SizedBox(height: 12),
                        AppDropDown(
                          selectedValue: homeController.selectedGate,
                          options: homeController.gates,
                          label: 'Gates',
                          validator: (value) => Validators.empty(value: value),
                        ),
                        SizedBox(height: 18),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Select Work Type',
                            style: TextStyle(
                              color: ColorConstants.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(height: 5),
                        Obx(
                          () => Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: homeController.workTypes.map((type) {
                                  return Row(
                                    children: [
                                      Radio<String>(
                                        value: type,
                                        groupValue: homeController
                                            .selectedWorkType.value,
                                        activeColor: ColorConstants.appRed,
                                        onChanged: (value) {
                                          homeController.selectedWorkType
                                              .value = value.toString();
                                          homeController.workTypeError.value =
                                              '';
                                        },
                                      ),
                                      Text(
                                        type,
                                        style: TextStyle(
                                            color: ColorConstants.white),
                                      ),
                                      const SizedBox(width: 12),
                                    ],
                                  );
                                }).toList(),
                              ),
                              if (homeController.workTypeError.isNotEmpty)
                                Padding(
                                  padding:
                                      const EdgeInsets.only(left: 12.0, top: 4),
                                  child: Text(
                                    homeController.workTypeError.value,
                                    style: TextStyle(
                                        color: ColorConstants.errorRed,
                                        fontSize: 12),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        SizedBox(height: 25),
                        Obx(() {
                          return AppButton(
                            text: 'Check-in',
                            onTap: () {
                              homeController.checkIn();
                            },
                            isLoading: homeController.isLoading.value,
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
