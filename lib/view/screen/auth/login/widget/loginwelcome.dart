import 'package:flutter/material.dart';

class LoginWelcome extends StatelessWidget {
  const LoginWelcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 10),
        Text(
          "Login",
          style: Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: 38),
        ),
        const SizedBox(height: 15),
        Text(
          "Welcome back, you’ve been missed!",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 50),
      ],
    );
  }
}
