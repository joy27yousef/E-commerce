import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/screen/userProfile/savedAdress/widgets/adress.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class SavedAdress extends StatelessWidget {
  const SavedAdress({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: SingleChildScrollView(child: Adress())),

            Boxtext(
              color: Appcolor.mainLight,
              ontapfun: () {
                context.goNamed(AppRoutes.addEditAdress);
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
