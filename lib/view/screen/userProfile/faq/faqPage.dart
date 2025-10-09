import 'package:e_commerce/controller/profile/faqController.dart';
import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FaqPage extends StatelessWidget {
  const FaqPage({super.key});

  @override
  Widget build(BuildContext context) {
    FaqController controller = Get.find();
    List filter = ['Ordering', 'Shipping', 'Returns', 'Account Manamment'];
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
        child: ListView(
          children: [
            Text(
              'Frequently Asked Questions',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                fontSize: 18,
                color: Appcolor.mainLight,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Find answers to common queries about our business',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                fontSize: 14,
                color: Appcolor.black,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 35),
            SizedBox(
              height: 37,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: filter.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, i) => Obx(
                  () => InkWell(
                    onTap: () {
                      controller.changeIndex(i);
                    },
                    child: Container(
                      height: 36,
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: controller.currentIndex == i
                                ? Appcolor.secondary
                                : Colors.grey.shade300,
                            width: 2,
                          ),
                        ),
                      ),
                      child: Center(
                        child: Expanded(
                          child: Text(
                            filter[i],
                            style: Theme.of(context).textTheme.bodySmall!
                                .copyWith(
                                  color: controller.currentIndex == i
                                      ? Appcolor.secondary
                                      : Appcolor.greyLight,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
