import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:flutter/material.dart';

class ResetpassWelcome extends StatelessWidget {
  const ResetpassWelcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: Image.asset(Appimages.login3, width: 210, height: 210)),
        SizedBox(height: 60),
        Text(
          'Create New Password',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        SizedBox(height: 12),
        Text(
          "Enter a new password below. Make sure it's strong and easy for you to remember.",
          style: Theme.of(context).textTheme.bodySmall,
        ),
        SizedBox(height: 35),
      ],
    );
  }
}
