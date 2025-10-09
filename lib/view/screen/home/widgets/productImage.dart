import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:flutter/material.dart';

class Productimage extends StatelessWidget {
  const Productimage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 131,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        image: DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage(Appimages.ads),
        ),
      ),
    );
  }
}
