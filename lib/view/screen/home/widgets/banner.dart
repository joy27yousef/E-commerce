import 'package:e_commerce/controller/homePageController.dart';
import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/data/remote/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class BannerImages extends StatelessWidget {
  HomePageController controller = Get.find();
  BannerImages({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          PageView.builder(
            controller: controller.pageController,
            itemCount: bannerImages.length,
            onPageChanged: (index) {
              controller.currentIndex.value = index;
            },
            itemBuilder: (context, index) {
              return Image.asset(
                bannerImages[index],
                fit: BoxFit.cover,
                width: double.infinity,
              );
            },
          ),
          Positioned(
            bottom: 10,
            child: Obx(() => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(bannerImages.length, (index) {
                    return AnimatedContainer(
                      width: controller.currentIndex.value == index ? 30 : 10,
                      height: 10,
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(22)),
                        color: controller.currentIndex.value == index
                            ? Colors.white
                            : Appcolor.greyLight,
                      ),
                    );
                  }),
                )),
          ),
        ],
      ),
    );
  }
}
