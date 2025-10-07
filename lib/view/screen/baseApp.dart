import 'package:e_commerce/core/constant/AppFont.dart';
import 'package:e_commerce/view/widgets/appBartitle.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:e_commerce/core/constant/AppColor.dart';

class BaseApp extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const BaseApp({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppbarTitle(),
        toolbarHeight: 85,
        // automaticallyImplyLeading: false,
      ),
      backgroundColor: Appcolor.background,
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => navigationShell.goBranch(index),
        backgroundColor: Appcolor.background,
        selectedItemColor: Appcolor.mainLight,
        unselectedItemColor: Appcolor.darkGray,
        selectedLabelStyle: TextStyle(
          fontSize: 12,
          fontFamily: AppFonts.inter,
          fontWeight: FontWeight.w400,
        ),
        unselectedLabelStyle: TextStyle(
          fontSize: 12,
          fontFamily: AppFonts.inter,
          fontWeight: FontWeight.w400,
        ),
        elevation: 5,
        iconSize: 26,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(FontAwesomeIcons.home),
            label: "Home",
          ),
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
    );
  }
}
