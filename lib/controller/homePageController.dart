import 'dart:async';
import 'package:e_commerce/data/remote/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePageController extends GetxController {
  var currentIndex = 0.obs;
  final PageController pageController = PageController();

  List<String> scrolePageTitle = [
    'Categories',
    'Top Rated',
    'New Arrival',
    'Best Selling',
  ];

  var scroledIndex = 0.obs;

  final GlobalKey section1Key = GlobalKey();
  final GlobalKey section2Key = GlobalKey();
  final GlobalKey section3Key = GlobalKey();
  final GlobalKey section4Key = GlobalKey();

  void scrollToSection(GlobalKey key) {
    if (key.currentContext != null) {
      Scrollable.ensureVisible(
        key.currentContext!,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void onInit() {
    super.onInit();

    // ننتظر حتى تُبنى الواجهة قبل بدء الـ Timer
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Timer.periodic(const Duration(seconds: 3), (timer) {
        if (!pageController.hasClients) return; // 🔒 حماية إضافية

        if (currentIndex.value < bannerImages.length - 1) {
          currentIndex.value++;
        } else {
          currentIndex.value = 0;
        }

        pageController.animateToPage(
          currentIndex.value,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      });
    });
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
