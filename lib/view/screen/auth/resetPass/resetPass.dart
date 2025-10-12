import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/screen/auth/resetPass/widgets/resetpassBottom.dart';
import 'package:e_commerce/view/screen/auth/resetPass/widgets/resetpassInput.dart';
import 'package:e_commerce/view/screen/auth/resetPass/widgets/resetpassWelcome.dart';
import 'package:e_commerce/view/widgets/leadingBack.dart';
import 'package:flutter/material.dart';

class ResetPasswordPage extends StatelessWidget {
  const ResetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: LeadingBack(color: Appcolor.greyLight),
        scrolledUnderElevation: 0,
        toolbarHeight: 40,
        backgroundColor: Appcolor.background,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [ResetpassWelcome(), ResetpassInput(), ResetpassBottom()],
        ),
      ),
    );
  }
}
