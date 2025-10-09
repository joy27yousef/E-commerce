import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/screen/userProfile/savedAdress/add&editAdress/widgets/newadressMap.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';

class AddEditAdress extends StatelessWidget {
  const AddEditAdress({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NewadressMap(),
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
