import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:flutter/material.dart';

class SignupWith extends StatelessWidget {
  const SignupWith({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Text(
            'Or continue with',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Color(0xFFA9AECA),
            ),
          ),
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(Appimages.google, width: 30),
            SizedBox(width: 20),
            Image.asset(Appimages.facebook, width: 30),
          ],
        ),
      ],
    );
  }
}
