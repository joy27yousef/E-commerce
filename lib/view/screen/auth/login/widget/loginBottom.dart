import 'package:e_commerce/controller/auth/loginController.dart';
import 'package:e_commerce/core/class/apiState.dart';
import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class LoginBottom extends StatelessWidget {
  final LoginController controller = Get.find();

  LoginBottom({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.state.value == RequestState.loading) {
        return const Center(child: CircularProgressIndicator());
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Boxtext(
            color: Appcolor.secondary,
            text: 'Sign in',
            ontapfun: () async {
              await controller.login(context);
            },
          ),
          const SizedBox(height: 18),
          Boxtext(
            color: Appcolor.mainLight,
            text: 'Create Account',
            ontapfun: () {
              context.goNamed(AppRoutes.signUpPage);
            },
          ),
          const SizedBox(height: 40),
        ],
      );
    });
  }
}
