import 'package:e_commerce/controller/auth/loginController.dart';
import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart'
    show AppRoutes, baseApp;
import 'package:e_commerce/core/function/validation.dart';
import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:go_router/go_router.dart';

class LoginInputs extends StatelessWidget {
  LoginInputs({super.key});
  LoginController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formstate,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Email
          Text("Email", style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 5),
          TextFormGen(
            mycontroller: controller.email,
            hint: 'email',
            lable: 'example',
            typekey: TextInputType.emailAddress,
            valid: (value) => FieldsValidator.validateEmail(email: value ?? ''),
          ),
          const SizedBox(height: 20),

          // Password
          Text("Password", style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 5),

          TextFormGen(
            mycontroller: controller.password,

            hint: 'password',
            lable: '**********',
            typekey: TextInputType.visiblePassword,
            valid: (value) =>
                FieldsValidator.validatePassword(password: value ?? ''),
            iconform: Icon(Icons.password),
            onTapicon: () {},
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
      ),
    );
  }
}
