import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/screen/auth/forgetPass/widgets/forgetpassBottom.dart';
import 'package:e_commerce/view/screen/auth/forgetPass/widgets/forgetpassInput.dart';
import 'package:e_commerce/view/screen/auth/forgetPass/widgets/forgetpassWelcome.dart';
import 'package:e_commerce/view/widgets/leadingBack.dart';
import 'package:flutter/material.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: LeadingBack(color: Appcolor.greyLight),
        backgroundColor: Appcolor.background,
        scrolledUnderElevation: 0,
        toolbarHeight: 40,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            ForgetpassWelcome(),
            ForgetpassInput(),
            ForgetpassBottom(),
          ],
        ),
      ),
    );
  }
}
