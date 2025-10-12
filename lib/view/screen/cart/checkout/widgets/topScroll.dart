import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';

class TopScroll extends StatelessWidget {
  final int tab;
  const TopScroll({super.key, required this.tab});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 10,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 4,
        itemBuilder: (context, i) => Container(
          height: 10,
          width: 73,
          margin: EdgeInsets.only(right: 8),
          decoration: BoxDecoration(
            color: tab >= i ? Appcolor.secondary : Appcolor.greyLight,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}
