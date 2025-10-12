import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/widgets/dropdownGen.dart';
import 'package:flutter/material.dart';

class ShippingDetails extends StatelessWidget {
  const ShippingDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 40),
        Text(
          'Shipping Details',
          style: Theme.of(
            context,
          ).textTheme.bodySmall!.copyWith(color: Appcolor.secondary),
        ),
        SizedBox(height: 20),
        Text(
          'Shipping Method Options',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
        ),
        SizedBox(height: 15),
        DropdownGen(
          hint: 'Standard Shipping',
          items: [],
          onChanged: (value) {},
        ),
        SizedBox(height: 40),
      ],
    );
  }
}
