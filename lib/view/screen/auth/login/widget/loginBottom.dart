import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
            context.goNamed(AppRoutes.homepage);
          },
          text: 'Sign in',
        ),
        const SizedBox(height: 18),
        Boxtext(
          color: Appcolor.mainLight,
          ontapfun: () {
            context.goNamed(AppRoutes.signUpPage);
          },
          text: 'Create Account',
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
