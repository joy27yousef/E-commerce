import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/screen/userProfile/paymentMethods/addCard/widgets/addcardInput.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';

class AddCardPage extends StatelessWidget {
  const AddCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            AddcardInput(),
            Boxtext(
              color: Appcolor.secondary,
              ontapfun: () {},
              text: 'Save Card',
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
