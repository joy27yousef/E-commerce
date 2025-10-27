import 'package:e_commerce/controller/auth/registerController.dart';
import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class SignpBottom extends StatelessWidget {
  SignpBottom({super.key});
  RegisterController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Boxtext(
          color: Appcolor.secondary,
          ontapfun: () {
            controller.Register(context);
          },
          text: 'Sign Up',
        ),
        const SizedBox(height: 18),

        Boxtext(
          color: Appcolor.mainLight,
          ontapfun: () {
            context.goNamed(AppRoutes.login);
          },
          text: 'Already have an account',
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
