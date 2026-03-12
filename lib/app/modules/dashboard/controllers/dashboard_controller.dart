import 'package:dhanraj/app/modules/aboutus/views/aboutus_view.dart';
import 'package:dhanraj/app/modules/gallary/views/gallary_view.dart';
import 'package:dhanraj/app/modules/home/views/home_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DashboardController extends GetxController {
  final selectedIndex = 0.obs;
  final List<Widget> pages = [
    Center(child: HomeView()),
    Center(child: GallaryView()),
    Center(child: AboutusView()),
  ];

  @override
  void onInit() {
    super.onInit();
  }

  void changeIndex(int index) {
    selectedIndex.value = index;
  }
}
