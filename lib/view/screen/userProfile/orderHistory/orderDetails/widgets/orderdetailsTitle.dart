import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/widgets/leadingBack.dart';
import 'package:flutter/material.dart';

class OrderdetailsTitle extends StatelessWidget {
  const OrderdetailsTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                LeadingBack(color: Appcolor.black),
                SizedBox(width: 12),
                Text(
                  '#1235489',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: Appcolor.black,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            Container(
              height: 30,
              width: 70,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(40),
                color: const Color.fromARGB(255, 225, 249, 232),
              ),
              child: Center(
                child: Text(
                  'Completed',
                  style: Theme.of(
                    context,
                  ).textTheme.labelLarge!.copyWith(color: Colors.green),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
