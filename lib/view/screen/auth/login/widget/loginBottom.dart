import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginBottom extends StatelessWidget {
  const LoginBottom({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Boxtext(
          color: Appcolor.secondary,
          ontapfun: () {
            Get.toNamed(AppRoutes.baseApp);
          },
          text: 'Sign in',
        ),
        const SizedBox(height: 18),

        Boxtext(
          color: Appcolor.mainLight,
          ontapfun: () {
            Get.offAllNamed(AppRoutes.signUpPage);
          },
          text: 'Create Account',
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
