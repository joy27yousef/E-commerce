import 'package:e_commerce/controller/mainAppController.dart';
import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/screen/home/homePage.dart';
import 'package:e_commerce/view/screen/userProfile/profilePage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class BaseApp extends StatelessWidget {
  BaseApp({super.key});
  final MainAppController controller = Get.find();

  final pages = [
    HomePage(),
    Center(child: Text('Favorites Page')),
    Center(child: Text('Notification Page')),
    ProfilePage(),
    Center(child: Text('Cart Page')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolor.background,
      body: Obx(() => pages[controller.currentIndex.value]), // لازم Obx
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          iconSize: 25,
          currentIndex:
              controller.currentIndex.value, // مهم لتحديد الصفحة المختارة
          backgroundColor: Appcolor.background,
          selectedItemColor: Appcolor.mainLight,
          unselectedItemColor: Appcolor.darkGray,
          onTap: (index) => controller.changePage(index), // تمرير index هنا
          items: const [
            BottomNavigationBarItem(icon: Icon(Iconsax.home5), label: "Home"),
            BottomNavigationBarItem(
              icon: Icon(Iconsax.heart),
              label: "Favorites",
            ),
            BottomNavigationBarItem(
              icon: Icon(Iconsax.notification),
              label: "Notification",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded),
              label: "Profile",
            ),
            BottomNavigationBarItem(
              icon: Icon(Iconsax.shopping_cart),
              label: "Cart",
            ),
          ],
        ),
      ),
    );
  }
}
