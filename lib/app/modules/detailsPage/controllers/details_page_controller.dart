import 'package:get/get.dart';

class DetailsPageController extends GetxController {
 RxInt selectedIndex = 0.obs;

 
  @override
  void onInit() {
    super.onInit();
  }
 void changeTab(int index){
    selectedIndex.value = index;
  }
 
}
