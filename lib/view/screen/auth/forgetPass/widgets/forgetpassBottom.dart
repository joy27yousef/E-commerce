import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class ForgetpassBottom extends StatelessWidget {
  const ForgetpassBottom({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Boxtext(
          color: Appcolor.secondary,
          ontapfun: () {
            context.goNamed(AppRoutes.verificationPage);
          },
          text: 'Submit',
        ),
      ],
    );
  }
}
