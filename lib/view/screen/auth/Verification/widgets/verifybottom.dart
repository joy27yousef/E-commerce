import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class VerifyBottom extends StatelessWidget {
  const VerifyBottom({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'I Didn’t receive the code ',
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
            fontSize: 16,
            color: Appcolor.darkGray,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Resend it',
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Appcolor.secondary,
          ),
        ),
        const SizedBox(height: 30),
        Boxtext(
          color: Appcolor.secondary,
          ontapfun: () {
            context.goNamed(AppRoutes.resetPasswordPage);
          },
          text: 'Submit',
        ),
      ],
    );
  }
}
