import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/screen/userProfile/settings/changPassword/widgets/changepassInput.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ChangepassInput(),
            Boxtext(
              color: Appcolor.secondary,
              ontapfun: () {},
              text: 'Save Changes',
            ),
          ],
        ),
      ),
    );
  }
}
