import 'package:e_commerce/core/cache/cacheHelper.dart';
import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/screen/userProfile/widgets/profileList.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class ProfileOptions extends StatelessWidget {
  const ProfileOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ProfileList(
          text: 'Your Profile',
          icon: Icon(
            Icons.person_outline_rounded,
            color: Appcolor.black,
            size: 25,
            weight: 1,
          ),
          onTap: () {
            context.goNamed(AppRoutes.editProfile);
          },
        ),
        ProfileList(
          text: 'Orders History',
          icon: Icon(
            Iconsax.shopping_bag,
            color: Appcolor.black,
            size: 25,
            weight: 1,
          ),
          onTap: () {
            context.goNamed(AppRoutes.orderHistoryPage);
          },
        ),

        ProfileList(
          text: 'Payment Methods',
          icon: Icon(
            Iconsax.wallet_money,
            color: Appcolor.black,
            size: 25,
            weight: 1,
          ),
          onTap: () {
            context.goNamed(AppRoutes.paymentMethodsPage);
          },
        ),
        ProfileList(
          text: 'Saved Addresses',
          icon: Icon(Iconsax.map_1, color: Appcolor.black, size: 25, weight: 1),
          onTap: () {
            context.goNamed(AppRoutes.savedAdress);
          },
        ),
        ProfileList(
          text: 'Settings',
          icon: Icon(
            Iconsax.setting,
            color: Appcolor.black,
            size: 25,
            weight: 1,
          ),
          onTap: () {
            context.goNamed(AppRoutes.settingsPage);
          },
        ),
        ProfileList(
          text: 'About US',
          icon: Icon(
            Iconsax.message_question,
            color: Appcolor.black,
            size: 25,
            weight: 1,
          ),
          onTap: () {
            context.goNamed(AppRoutes.aboutusPage);
          },
        ),
        ProfileList(
          text: 'Privacy & Policy',
          icon: Icon(
            Iconsax.archive_book,
            color: Appcolor.black,
            size: 25,
            weight: 1,
          ),
          onTap: () {
            context.goNamed(AppRoutes.privacyPolicyPage);
          },
        ),
        ProfileList(
          text: 'FAQs',
          icon: Icon(
            Iconsax.message_question,
            color: Appcolor.black,
            size: 25,
            weight: 1,
          ),
          onTap: () {
            context.goNamed(AppRoutes.faqPage);
          },
        ),
        ProfileList(
          text: 'Contact Us',
          icon: Icon(
            Iconsax.headphone,
            color: Appcolor.black,
            size: 25,
            weight: 1,
          ),
          onTap: () {
            context.goNamed(AppRoutes.contactusPage);
          },
        ),
        ListTile(
          minTileHeight: 70,
          leading: Icon(Iconsax.logout, weight: 30, color: Color(0xFFD43565)),
          title: Text(
            'Log out',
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
              color: Appcolor.greyLight,
            ),
            onTap: () {
              CacheHelper().removeData(key: 'token');
              CacheHelper().removeData(key: 'userId');
              context.goNamed(AppRoutes.login);
            },
          ),
        ),
      ],
    );
  }
}
