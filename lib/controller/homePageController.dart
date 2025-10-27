import 'dart:async';
import 'package:dio/dio.dart';
import 'package:e_commerce/core/api/dioConsumer.dart';
import 'package:e_commerce/core/class/apiState.dart';
import 'package:e_commerce/core/errors/errorModel.dart';
import 'package:e_commerce/core/repo/AppRepository.dart';
import 'package:e_commerce/data/models/home/adsSliderModel.dart';
import 'package:e_commerce/data/models/home/brandsModel.dart';
import 'package:e_commerce/data/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePageController extends GetxController {
  var currentIndex = 0.obs;
  final PageController pageController = PageController();
  late final AppRepository repo;
  final state = RequestState.idle.obs;
  final error = Rxn<ErrorModel>();
  final ads = <AdData>[].obs;
  final brand = <BrandModel>[].obs;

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
    repo = AppRepository(api: DioConsumer(dio: Dio()));
    getADS();
    getBrands();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Timer.periodic(const Duration(seconds: 3), (timer) {
        if (!pageController.hasClients) return;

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

  Future<void> getADS() async {
    state.value = RequestState.loading;

    final response = await repo.adsliderData();
    update();
    response.fold(
      (failure) {
        error.value = failure;
        state.value = RequestState.error;
      },

      (data) {
        state.value = RequestState.success;
        if (data.status && data.data.isNotEmpty) {
          ads.assignAll(data.data);
        }
      },
    );
    update();
  }

  Future<void> getBrands() async {
    state.value = RequestState.loading;

    final response = await repo.brandsData();
    update();
    response.fold(
      (failure) {
        error.value = failure;
        state.value = RequestState.error;
      },

      (data) {
        state.value = RequestState.success;
        if (data.status && data.data.isNotEmpty) {
          brand.assignAll(data.data);
        }
      },
    );
    update();
  }
}
