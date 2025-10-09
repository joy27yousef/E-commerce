import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/screen/userProfile/settings/changeEmail/widgets/changeemailInput.dart';
import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';

class ChangeemailPage extends StatelessWidget {
  const ChangeemailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ChangeemailInput(),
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
