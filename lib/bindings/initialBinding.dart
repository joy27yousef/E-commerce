import 'package:e_commerce/controller/auth/loginController.dart'
    show LoginController;
import 'package:e_commerce/controller/auth/registerController.dart';
import 'package:e_commerce/controller/home/categoryController.dart';
import 'package:e_commerce/controller/home/homePageController.dart'
    show HomePageController;
import 'package:e_commerce/controller/home/pruductController.dart';
import 'package:e_commerce/controller/mainAppController.dart';
import 'package:e_commerce/controller/profile/faqController.dart';
import 'package:get/get.dart';

class Initialbinding extends Bindings {
  @override
  void dependencies() {
    Get.put(HomePageController());
    Get.put(LoginController());
    Get.put(MainAppController());
    Get.put(FaqController());
    Get.put(RegisterController());
    Get.put(CategoryController());
    Get.put(ProductViewController());
  }
}
