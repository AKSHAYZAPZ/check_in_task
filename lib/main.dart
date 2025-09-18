import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:work_meter_task/routes/app_pages.dart';
import 'package:work_meter_task/routes/app_routes.dart';
import 'package:work_meter_task/utils/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
        title: 'Flutter Task',
        debugShowCheckedModeBanner: false,
        getPages: AppPages.appPages,
        theme: AppTheme.darkTheme,
        initialRoute: AppRoute.login);
  }
}
