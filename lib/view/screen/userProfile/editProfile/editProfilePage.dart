import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/screen/userProfile/editProfile/widgets/editProfileOptions.dart';
import 'package:e_commerce/view/screen/userProfile/editProfile/widgets/editeUserImage.dart';
import 'package:e_commerce/view/widgets/appBartitle.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';

class EditProfile extends StatelessWidget {
  const EditProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 85,
        automaticallyImplyLeading: false,
        title: AppbarTitle(),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: ListView(
          children: [
            EditeUserImage(), // Email
            EditProfileOptions(),
            Boxtext(
              color: Appcolor.secondary,
              ontapfun: () {},
              text: 'Save Changes',
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
