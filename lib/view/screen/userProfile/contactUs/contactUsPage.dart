import 'package:e_commerce/view/screen/userProfile/contactUs/widgets/ContactLocation.dart';
import 'package:e_commerce/view/screen/userProfile/contactUs/widgets/contactFollowus.dart';
import 'package:e_commerce/view/screen/userProfile/contactUs/widgets/contactUsInput.dart';
import 'package:flutter/material.dart';

class ContactusPage extends StatelessWidget {
  ContactusPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 15),
        child: ListView(
          children: [ContactUsInput(), ContactLocation(), ContactFollowus()],
        ),
      ),
    );
  }
}
