import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class OrdertdetailsAdress extends StatelessWidget {
  const OrdertdetailsAdress({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Shipping Address',
          style: Theme.of(
            context,
          ).textTheme.bodySmall!.copyWith(color: Appcolor.secondary),
        ),
        SizedBox(height: 15),

        ListTile(
          leading: Icon(Iconsax.location5, color: Color(0xFF41A5EE)),
          title: Text(
            'Home Address',
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          subtitle: Text(
            '4140 Parker Rd. Allentown, New Mexico 31134',
            style: Theme.of(context).textTheme.labelLarge!.copyWith(
              fontWeight: FontWeight.w400,
              color: Appcolor.darkGray,
              fontSize: 12,
            ),
          ),
        ),
        SizedBox(height: 25),
      ],
    );
  }
}
