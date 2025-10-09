import 'package:e_commerce/controller/homePageController.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:e_commerce/view/screen/home/widgets/product.dart';
import 'package:e_commerce/view/screen/home/widgets/productImage.dart';
import 'package:e_commerce/view/widgets/titleAndViewall.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllProducts extends StatelessWidget {
  AllProducts({super.key});
  HomePageController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleAndViewall(
          key: controller.section2Key,
          text: 'Top Rated',
          onTap: () {},
        ),
        SizedBox(height: 24),
        Product(),
        SizedBox(height: 30),

        TitleAndViewall(
          key: controller.section3Key,
          text: 'New Arrival',
          onTap: () {},
        ),
        SizedBox(height: 24),
        Product(),
        SizedBox(height: 30),
        TitleAndViewall(
          key: controller.section4Key,
          text: 'Best Selling',
          onTap: () {},
        ),
        SizedBox(height: 24),
        Product(),
        SizedBox(height: 30),

        // TitleAndViewall(text: 'New Arrival', onTap: () {}),
        // SizedBox(height: 24),
        // Product(),
        // SizedBox(height: 50),
        Productimage(),
        SizedBox(height: 50),
      ],
    );
  }
}
