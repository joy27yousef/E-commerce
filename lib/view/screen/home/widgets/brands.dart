import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:e_commerce/view/widgets/titleAndViewall.dart';
import 'package:flutter/material.dart';

class Brands extends StatelessWidget {
  const Brands({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleAndViewall(text: 'Brands', onTap: () {}),
        SizedBox(height: 30),
        SizedBox(
          height: 77,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            itemBuilder: (context, i) => Container(
              width: 133,
              margin: EdgeInsets.only(right: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(4)),
                border: Border.all(color: Appcolor.greyLight, width: 0.5),
              ),
              child: Center(child: Image.asset(Appimages.brand)),
            ),
          ),
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
