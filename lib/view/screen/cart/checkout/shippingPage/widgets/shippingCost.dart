import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';

class ShippingCost extends StatelessWidget {
  const ShippingCost({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Shipping Cost',
          style: Theme.of(
            context,
          ).textTheme.bodySmall!.copyWith(color: Appcolor.secondary),
        ),
        SizedBox(height: 20),
        Text(
          'Standard Shipping:',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(color: Appcolor.black),
        ),
        SizedBox(height: 15),
        Text(
          'Cost: \$4.99 (Free on orders over \$50)',
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
            color: Appcolor.black,
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),
        SizedBox(height: 40),
      ],
    );
  }
}
