import 'package:e_commerce/view/screen/auth/signUp/widgets/signpBottom.dart';
import 'package:e_commerce/view/screen/auth/signUp/widgets/signupInput.dart';
import 'package:e_commerce/view/screen/auth/signUp/widgets/signupWith.dart';
import 'package:flutter/material.dart';

class SignUpPage extends StatelessWidget {
  SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Text(
              "Create Account",
              style: Theme.of(context).textTheme.titleLarge,
            ),

            Signupinput(),
            SignpBottom(),
            SignupWith(),
          ],
        ),
      ),
    );
  }
}
