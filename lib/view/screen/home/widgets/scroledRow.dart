import 'package:e_commerce/controller/home/homePageController.dart';
import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/data/static.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ScroledRow extends StatelessWidget {
  ScroledRow({super.key});
  HomePageController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 35,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Obx(
          () => Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(scrolePageTitle.length, (i) {
              final isActive = controller.scroledIndex.value == i;
              return GestureDetector(
                onTap: () {
                  controller.scroledIndex.value = i;
                  if (i == 0) {
                    controller.scrollToSection(controller.section1Key);
                  }
                  if (i == 1) {
                    controller.scrollToSection(controller.section2Key);
                  }
                  if (i == 2) {
                    controller.scrollToSection(controller.section3Key);
                  }
                  if (i == 3) {
                    controller.scrollToSection(controller.section4Key);
                  }
                },
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 9),
                      child: Text(
                        scrolePageTitle[i],
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: isActive ? Appcolor.black : Appcolor.darkGray,
                        ),
                      ),
                    ),
                    isActive
                        ? Container(
                            height: 3.5,
                            width: 30,
                            decoration: BoxDecoration(
                              color: Appcolor.black,
                              borderRadius: BorderRadius.circular(5),
                            ),
                          )
                        : SizedBox(),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
