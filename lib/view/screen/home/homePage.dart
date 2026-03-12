import 'package:e_commerce/controller/home/homePageController.dart'
    show HomePageController;
import 'package:e_commerce/view/screen/home/widgets/homePageProducts.dart';
import 'package:e_commerce/view/screen/home/widgets/banner.dart';
import 'package:e_commerce/view/screen/home/widgets/brands.dart';
import 'package:e_commerce/view/screen/home/widgets/categories.dart';
import 'package:e_commerce/view/screen/home/widgets/scroledRow.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  HomePageController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            ScroledRow(),
            BannerImages(),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Categories(key: controller.section1Key),
                  SizedBox(height: 24),
                  HomePageProducts(),
                  Brands(),
                ],
              ),
            ),
          ]
        ),
      ),
    );
  }
}
