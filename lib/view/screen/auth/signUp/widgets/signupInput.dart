import 'package:e_commerce/controller/auth/registerController.dart';
import 'package:e_commerce/core/function/validation.dart';
import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Signupinput extends StatelessWidget {
  Signupinput({super.key});
  RegisterController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: controller.formstate,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          // Email
          Text("Email", style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 5),

          TextFormGen(
            hint: 'email',
            lable: 'example',
            typekey: TextInputType.emailAddress,
            mycontroller: controller.email,
            valid: (value) => FieldsValidator.validateEmail(email: value ?? ''),
          ),
          const SizedBox(height: 20),
          // name
          Text("Full Name", style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 5),

          TextFormGen(
            hint: ' Name',
            lable: 'Your Name',
            typekey: TextInputType.name,
            mycontroller: controller.name,
            valid: (value) => FieldsValidator.validateEmpty(value),
          ),
          const SizedBox(height: 20),
          // password
          Text("Password", style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: 5),

          TextFormGen(
            hint: ' password',
            lable: '**********',
            typekey: TextInputType.name,
            mycontroller: controller.password,
            valid: (value) =>
                FieldsValidator.validatePassword(password: value ?? ''),
          ),
          const SizedBox(height: 20),
          // Confirm Password
          Text(
            "Confirm Password",
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 5),
          TextFormGen(
            hint: ' password',
            lable: '**********',
            typekey: TextInputType.name,
            valid: (value) => FieldsValidator.matchPassword(
              value1: controller.password.text, // القيمة الأصلية
              value2: value ?? "",
              password: controller.password.text,
            ),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}
