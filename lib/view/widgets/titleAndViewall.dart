import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';

class TitleAndViewall extends StatelessWidget {
  final String text;
  final void Function() onTap;
  const TitleAndViewall({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text,
          style: Theme.of(context).textTheme.titleLarge!.copyWith(fontSize: 14),
        ),
        InkWell(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          onTap: onTap,
          child: Text(
            'View All',
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              fontSize: 12,
              color: Appcolor.shadeBlue,
            ),
          ),
        ),
      ],
    );
  }
}
