import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:work_meter_task/utils/constants/color_constants.dart';

class AppDropDown extends StatelessWidget {
  final RxString selectedValue;
  final List<String> options;
  final String? label;
  final String? Function(String?)? validator;

  const AppDropDown(
      {super.key,
      required this.selectedValue,
      required this.options,
      this.label,
      this.validator});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: DropdownButtonFormField<String>(
          value: selectedValue.value.isEmpty ? null : selectedValue.value,
          decoration: InputDecoration(
            labelText: label,
            labelStyle:
                TextStyle(fontSize: 14, color: ColorConstants.lightGray),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: ColorConstants.lightGray),
              borderRadius: BorderRadius.circular(8),
            ),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: ColorConstants.lightGray),
              borderRadius: BorderRadius.circular(8),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: ColorConstants.lightGray),
              borderRadius: BorderRadius.circular(8),
            ),
            isDense: true,
            contentPadding: EdgeInsets.all(12),
          ),
          items: options.map((type) {
            return DropdownMenuItem(
              value: type,
              child: Text(type),
            );
          }).toList(),
          onChanged: (value) {
            selectedValue.value = value ?? '';
          },
          validator: validator,
          autovalidateMode: AutovalidateMode.onUserInteraction,
        ),
      ),
    );
  }
}
