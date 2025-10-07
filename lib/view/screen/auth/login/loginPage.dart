import 'package:e_commerce/view/screen/auth/login/widget/loginInputs.dart';
import 'package:e_commerce/view/screen/auth/login/widget/loginBottom.dart';
import 'package:e_commerce/view/screen/auth/login/widget/loginWith.dart';
import 'package:e_commerce/view/screen/auth/login/widget/loginwelcome.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            LoginWelcome(),
            LoginInputs(),
            LoginBottom(),
            LoginWith(),
          ],
        ),
      ),
    );
  }
}
