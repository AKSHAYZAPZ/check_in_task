import 'package:flutter/material.dart';

import '../constants/color_constants.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: ColorConstants.black,
      textTheme: ThemeData.dark().textTheme.apply(
          bodyColor: ColorConstants.white,
          displayColor: ColorConstants.white,
          fontFamily: 'DMSans'),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: ColorConstants.white,
        selectionColor: ColorConstants.shadowGray,
        selectionHandleColor: ColorConstants.appRed,
      ),
      checkboxTheme: CheckboxThemeData(
        side: BorderSide(color: ColorConstants.shadowGray),
        fillColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.selected)) {
            return ColorConstants.white;
          }
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(ColorConstants.white),
      ),
    );
  }
}
