import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:flutter/material.dart';

class ForgetpassWelcome extends StatelessWidget {
  const ForgetpassWelcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: Image.asset(Appimages.login1, width: 210, height: 210)),
        SizedBox(height: 60),
        Text('Forgot Password', style: Theme.of(context).textTheme.titleLarge),
        SizedBox(height: 12),
        Text(
          'Please enter the email address associated with your account.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        SizedBox(height: 35),
      ],
    );
  }
}
