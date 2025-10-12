import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart'
    show AppRoutes, baseApp;
import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:go_router/go_router.dart';

class LoginInputs extends StatelessWidget {
  const LoginInputs({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Email
        Text("Email", style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 5),

        TextFormGen(
          hint: 'email',
          lable: 'example',
          typekey: TextInputType.emailAddress,
        ),
        const SizedBox(height: 20),

        // Password
        Text("Password", style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 5),

        TextFormGen(
          hint: 'password',
          lable: '**********',
          typekey: TextInputType.visiblePassword,
        ),
        const SizedBox(height: 10),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(),
            InkWell(
              onTap: () => context.pushNamed(AppRoutes.forgetpass),
              child: Text(
                'Forget Password?',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  color: Appcolor.secondary,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 50),
      ],
    );
  }
}
