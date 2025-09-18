import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../home/view/home_screen.dart';

class BottomNavController extends GetxController {
  RxInt selectedIndex = 0.obs;
  final List<Widget> pages = [
    HomeScreen(),
    Center(child: Text("Activities", style: TextStyle(fontSize: 24))),
    Center(child: Text("Jobs", style: TextStyle(fontSize: 24))),
    Center(child: Text("Notification", style: TextStyle(fontSize: 24))),
  ];
  void changeIndex(int index) {
    selectedIndex.value = index;
  }
}
