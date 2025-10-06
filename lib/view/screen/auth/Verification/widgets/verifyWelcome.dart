import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:flutter/material.dart';

class Verifywelcome extends StatelessWidget {
  const Verifywelcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: Image.asset(Appimages.login2, width: 210, height: 210)),
        SizedBox(height: 60),
        Text(
          'Verification Code',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        SizedBox(height: 12),
        Text(
          "Check your email for the verification code and enter it below to proceed with resetting your password.",
          style: Theme.of(context).textTheme.bodySmall,
        ),
        SizedBox(height: 35),
      ],
    );
  }
}
