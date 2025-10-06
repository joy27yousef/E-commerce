import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/screen/userProfile/widgets/profileList.dart'
    show ProfileList;
import 'package:e_commerce/view/widgets/appBartitle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppbarTitle(),
        toolbarHeight: 85,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProfileList(
              text: 'Change Password',
              icon: Icon(Iconsax.lock),
              onTap: () {
                Get.toNamed(AppRoutes.changePasswordPage);
              },
              withdivider: false,
            ),

            ProfileList(
              text: 'Change Email',
              icon: Icon(Iconsax.edit),
              onTap: () {},
              withdivider: false,
            ),

            ProfileList(
              text: 'Change Language',
              icon: Icon(Iconsax.language_square),
              onTap: () {},
              withdivider: false,
            ),
            ListTile(
              minTileHeight: 70,
              leading: Icon(
                Iconsax.warning_2,
                weight: 30,
                color: Color(0xFFD43565),
              ),
              title: Text(
                'Deactivate Account',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFD43565),
                ),
              ),
              trailing: InkWell(
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Color(0xFFD43565),
                ),
                onTap: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
