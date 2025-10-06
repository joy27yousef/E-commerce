import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class EditeUserImage extends StatelessWidget {
  const EditeUserImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 20),
        Column(
          children: [
            Stack(
              children: [
                Center(
                  child: Container(
                    height: 120,
                    width: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(60),
                      image: DecorationImage(
                        image: AssetImage(Appimages.profileIMG),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  left: 80,
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Appcolor.darkBlue,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Iconsax.edit_2, color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
            SizedBox(height: 14),
            Text(
              'Joy Yousef',
              style: TextStyle(
                color: Appcolor.darkBlue,
                fontSize: 22,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        SizedBox(height: 28),
      ],
    );
  }
}
