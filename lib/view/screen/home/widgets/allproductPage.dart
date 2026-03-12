import 'package:e_commerce/controller/home/pruductController.dart';
import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/screen/home/widgets/productVerticalList.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AllProductPage extends StatelessWidget {
  AllProductPage({super.key});
  final ProductViewController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          children: [
            Text(
              'Products',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Appcolor.black,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 25),
            Expanded(
              child: ProductVerticalList(products: controller.bestSelling),
            ),
          ],
        ),
      ),
    );
  }
}
