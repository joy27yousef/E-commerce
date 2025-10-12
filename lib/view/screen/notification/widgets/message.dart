import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:flutter/material.dart';

class Message extends StatelessWidget {
  const Message({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 133,
      padding: EdgeInsets.symmetric(horizontal: 37, vertical: 15),
      child: Column(
        children: [
          Row(
            children: [
              Image.asset(Appimages.product, width: 40, height: 40),
              SizedBox(width: 10),
              Text(
                'Promotional Offer',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(
            'Special Offer Alert! Enjoy a 15% discount on all fashion items. Use code: FASHION15.',
            style: Theme.of(context).textTheme.labelLarge,
          ),
          SizedBox(height: 2),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                'Today · 11:34 AM',
                style: Theme.of(
                  context,
                ).textTheme.labelLarge!.copyWith(color: Appcolor.greyLight),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
