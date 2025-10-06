import 'package:e_commerce/controller/homePageController.dart' show HomePageController;
import 'package:e_commerce/controller/mainAppController.dart';
import 'package:get/get.dart';
import 'package:get/get_instance/src/bindings_interface.dart';


class Initialbinding extends Bindings {
  @override
  void dependencies() {
    Get.put(HomePageController());
    Get.put(MainAppController());

    // Get.lazyPut<CalendarControllerX>(() => CalendarControllerX());
  }
}
