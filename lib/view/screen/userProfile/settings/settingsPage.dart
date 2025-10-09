import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/screen/userProfile/widgets/profileList.dart'
    show ProfileList;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 15),
            ProfileList(
              text: 'Change Password',
              icon: Icon(Iconsax.lock),
              onTap: () {
                context.goNamed(AppRoutes.changePasswordPage);
              },
              withdivider: false,
            ),

            ProfileList(
              text: 'Change Email',
              icon: Icon(Iconsax.edit),
              onTap: () {
                context.goNamed(AppRoutes.changeemailPage);
              },
              withdivider: false,
            ),

            ProfileList(
              text: 'Change Language',
              icon: Icon(Iconsax.language_square),
              onTap: () {
                context.goNamed(AppRoutes.changeLanguage);
              },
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
