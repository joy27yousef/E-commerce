import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/data/remote/static.dart';
import 'package:flutter/material.dart';

class AcceptedCart extends StatelessWidget {
  const AcceptedCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'We Accept',
          style: Theme.of(
            context,
          ).textTheme.titleLarge!.copyWith(fontSize: 16, color: Appcolor.black),
        ),
        SizedBox(height: 15),
        SizedBox(
          height: 30,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: cartAccepted.length,
            itemBuilder: (context, i) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Image.asset(cartAccepted[i], width: 55),
            ),
          ),
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
