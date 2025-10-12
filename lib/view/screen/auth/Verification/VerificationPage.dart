import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/screen/auth/Verification/widgets/verifyInput.dart';
import 'package:e_commerce/view/screen/auth/Verification/widgets/verifyWelcome.dart';
import 'package:e_commerce/view/screen/auth/Verification/widgets/verifybottom.dart';
import 'package:e_commerce/view/widgets/leadingBack.dart';
import 'package:flutter/material.dart';

class VerificationPage extends StatelessWidget {
  const VerificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        toolbarHeight: 40,
        backgroundColor: Appcolor.background,
        leading: LeadingBack(color: Appcolor.greyLight),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [Verifywelcome(), Verifyinput(), VerifyBottom()],
        ),
      ),
    );
  }
}
