import 'package:dhanraj/app/routes/app_pages.dart';
import 'package:get/get.dart';

class SplashScreenController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    startApp();
  }

  Future<void> startApp() async {
    await Future.delayed(Duration(seconds: 2), () {
      Get.offAllNamed(Routes.DASHBOARD);
    });
  }
}
