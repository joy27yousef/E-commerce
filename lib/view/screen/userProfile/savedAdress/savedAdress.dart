import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/widgets/appBartitle.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SavedAdress extends StatelessWidget {
  const SavedAdress({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppbarTitle(),
        toolbarHeight: 85,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 35,
              width: 80,
              decoration: BoxDecoration(
                color: Appcolor.mainLight,
                borderRadius: BorderRadius.circular(50),
              ),
              child: Center(
                child: Text(
                  'Default',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall!.copyWith(color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Home',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '5799 58.. Street exit 8',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: Appcolor.darkGray,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Germany',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: Appcolor.darkGray,
                    ),
                  ),
                  SizedBox(height: 20),
                  Divider(color: Appcolor.greyLight),
                  SizedBox(height: 20),
                  Text(
                    'Home',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '5799 58.. Street exit 8',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: Appcolor.darkGray,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Germany',
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w400,
                      fontSize: 16,
                      color: Appcolor.darkGray,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            Boxtext(
              color: Appcolor.mainLight,
              ontapfun: () {
                Get.toNamed(AppRoutes.addEditAdress);
              },
              text: 'Add New Addresses',
            ),
            const SizedBox(height: 15),
            Boxtext(
              color: Appcolor.secondary,
              ontapfun: () {},
              text: 'Save Changes',
            ),
          ],
        ),
      ),
    );
  }
}
