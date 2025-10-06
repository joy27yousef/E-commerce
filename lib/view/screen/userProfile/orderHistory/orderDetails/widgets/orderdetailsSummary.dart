import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';

class OrderdetailsSummary extends StatelessWidget {
  const OrderdetailsSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          'Costs Summary',
          style: Theme.of(
            context,
          ).textTheme.bodySmall!.copyWith(color: Appcolor.secondary),
        ),
        SizedBox(height: 15),
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Subtotal',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall!.copyWith(color: Appcolor.black),
                  ),
                  Text(
                    '\$159.96',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall!.copyWith(color: Appcolor.black),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 7.5,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Promotions/Discounts',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall!.copyWith(color: Appcolor.black),
                  ),
                  Text(
                    '-\$15.00',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall!.copyWith(color: Appcolor.black),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              child: Text(
                '(Standard Rate - Price may vary depending on the item/destination. TECS Staff will contact you.)',
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  color: Appcolor.darkGray,
                  fontSize: 12,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Subtotal',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall!.copyWith(color: Appcolor.black),
                  ),
                  Text(
                    '\$159.96',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall!.copyWith(color: Appcolor.black),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 7.5,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Tax',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall!.copyWith(color: Appcolor.black),
                  ),
                  Text(
                    '(7%) \$11.19',
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall!.copyWith(color: Appcolor.black),
                  ),
                ],
              ),
            ),
            Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 7.5,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total',
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      color: Appcolor.mainLight,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    '\$165.14',
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      color: Appcolor.mainLight,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 40),
      ],
    );
  }
}
