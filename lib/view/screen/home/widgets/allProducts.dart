import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:e_commerce/view/screen/home/widgets/product.dart';
import 'package:e_commerce/view/widgets/titleAndViewall.dart';
import 'package:flutter/material.dart';

class AllProducts extends StatelessWidget {
  const AllProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleAndViewall(text: 'Best Selling', onTap: () {}),
        SizedBox(height: 24),
        Product(),
        SizedBox(height: 30),
        TitleAndViewall(text: 'New Arrival', onTap: () {}),
        SizedBox(height: 24),
        Product(),
        SizedBox(height: 30),
        TitleAndViewall(text: 'Best Selling', onTap: () {}),
        SizedBox(height: 24),
        Product(),
        SizedBox(height: 30),
        TitleAndViewall(text: 'Top Rated', onTap: () {}),
        SizedBox(height: 24),
        Product(),
        SizedBox(height: 50),
        Container(
          height: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage(Appimages.ads),
            ),
          ),
        ),
        SizedBox(height: 50),
      ],
    );
  }
}
