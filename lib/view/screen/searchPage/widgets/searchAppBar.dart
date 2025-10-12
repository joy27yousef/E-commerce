import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppFont.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class SearchAppBar extends StatelessWidget {
  const SearchAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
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
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Search for products ...',
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 10),
                prefixIcon: Icon(Iconsax.search_normal),
                prefixIconColor: Appcolor.darkGray,
                hintStyle: TextStyle(
                  fontFamily: AppFonts.inter,
                  fontSize: 15,
                  fontWeight: FontWeight.w300,
                  color: Appcolor.darkGray,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
