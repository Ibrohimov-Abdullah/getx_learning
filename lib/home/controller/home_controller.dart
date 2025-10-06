import 'package:get/get.dart';

class HomeController extends GetxController {

  @override
  void onInit() { // init state bilan birxil (Stf)
    // TODO: implement onInit
    super.onInit();
  }

  RxInt qiymat = 0.obs; // obs qiymat yangilanadi



  yanglash() {
    qiymat++;
  }
}