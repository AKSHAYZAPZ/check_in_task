import 'package:flutter/material.dart';
import 'package:work_meter_task/utils/constants/color_constants.dart';

class AppTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final String? Function(String?)? validator;

  const AppTextFormField({
    super.key,
    required this.controller,
    required this.hintText,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      validator: validator,
      style: TextStyle(color: ColorConstants.white),
      decoration: InputDecoration(
        filled: true,
        fillColor: ColorConstants.shadowGray.withValues(alpha: 0.5),
        hintText: hintText,
        hintStyle: TextStyle(color: ColorConstants.grey),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorConstants.shadowGray),
          borderRadius: BorderRadius.circular(8),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorConstants.white),
          borderRadius: BorderRadius.circular(8),
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: ColorConstants.shadowGray),
          borderRadius: BorderRadius.circular(8),
        ),
        contentPadding: const EdgeInsets.all(
          12,
        ),
      ),
    );
  }
}
