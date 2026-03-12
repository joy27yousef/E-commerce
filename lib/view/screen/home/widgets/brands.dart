import 'package:e_commerce/controller/home/homePageController.dart';
import 'package:e_commerce/core/api/AppEndpoint.dart';
import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/widgets/titleAndViewall.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class Brands extends StatelessWidget {
  Brands({super.key});
  final HomePageController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleAndViewall(
          text: 'Brands',
          onTap: () {
            context.pushNamed(AppRoutes.allBrands);
          },
        ),
        const SizedBox(height: 30),
        Obx(() {
          if (controller.brand.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          return SizedBox(
            height: 77,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: controller.brand.length,
              itemBuilder: (context, i) {
                final brand = controller.brand[i];
                return Container(
                  width: 133,
                  margin: const EdgeInsets.only(right: 16),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(4)),
                    border: Border.all(color: Appcolor.greyLight, width: 0.5),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.network(
                      "${AppEndpoint.storage}${brand.logo}",
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.error),
                    ),
                  ),
                );
              },
            ),
          );
        }),
        const SizedBox(height: 30),
      ],
    );
  }
}
