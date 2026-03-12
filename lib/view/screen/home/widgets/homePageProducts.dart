import 'package:e_commerce/controller/home/homePageController.dart';
import 'package:e_commerce/controller/home/pruductController.dart';

import 'package:e_commerce/core/constant/AppRoutes.dart';

import 'package:e_commerce/view/screen/home/widgets/productHorizontalList.dart';
import 'package:e_commerce/view/screen/home/widgets/productImage.dart';
import 'package:e_commerce/view/widgets/titleAndViewall.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class HomePageProducts extends StatelessWidget {
  HomePageProducts({super.key});
  
  HomePageController controller = Get.find();
  ProductViewController productController = Get.find();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleAndViewall(
          key: controller.section2Key,
          text: 'Top Rated',
          onTap: () {
            // context.pushNamed(AppRoutes.mainCat);
          },
        ),
        SizedBox(height: 24),
        // ProductPart(),
        SizedBox(height: 30),
        TitleAndViewall(
          key: controller.section3Key,
          text: 'New Arrival',
          onTap: () {
            context.pushNamed(AppRoutes.allProductPage);
          },
        ),
        SizedBox(height: 24),
        ProductHorizontalList(products: productController.newArrived),
        SizedBox(height: 30),
        TitleAndViewall(
          key: controller.section4Key,
          text: 'Best Selling',
          onTap: () {
            context.pushNamed(AppRoutes.allProductPage);
          },
        ),
        SizedBox(height: 24),
        ProductHorizontalList(products: productController.bestSelling),
        SizedBox(height: 30),
        Productimage(),
        SizedBox(height: 50),
      ],
    );
  }
}
