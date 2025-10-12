import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppFont.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

class AppbarTitle extends StatelessWidget {
  const AppbarTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.pushNamed(AppRoutes.searchPage);
      },
      borderRadius: BorderRadius.circular(15),
      child: Row(
        children: [
          Image.asset(Appimages.vector),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                children: [
                  SizedBox(width: 15),
                  Image.asset(Appimages.search),
                  SizedBox(width: 5),
                  Text(
                    'Search for products ...',
                    style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      fontWeight: FontWeight.w300,
                      color: Appcolor.darkGray,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
