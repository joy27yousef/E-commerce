import 'package:e_commerce/controller/auth/loginController.dart' show LoginController;
import 'package:e_commerce/controller/homePageController.dart'
    show HomePageController;
import 'package:e_commerce/controller/mainAppController.dart';
import 'package:e_commerce/controller/profile/faqController.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';

class Initialbinding extends Bindings {
  @override
  void dependencies() {
    Get.put(HomePageController());
    Get.put(LoginController());
    Get.put(MainAppController());
    Get.put(FaqController());

    // Get.lazyPut<CalendarControllerX>(() => CalendarControllerX());
  }
}
