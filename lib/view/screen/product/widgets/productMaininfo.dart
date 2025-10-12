import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:iconsax/iconsax.dart';

class ProductMaininfo extends StatelessWidget {
  const ProductMaininfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Armeria Mid-Season Jacket ES.L Men',
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            fontWeight: FontWeight.w500,
            color: Appcolor.mainLight,
            fontSize: 20,
          ),
        ),
        SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text(
                  '\$89.99 USD',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Appcolor.secondary,
                  ),
                ),
                SizedBox(width: 5),
                Text(
                  '100 USD',

                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: Appcolor.greyLight,
                    decoration: TextDecoration.lineThrough,
                    decorationColor: Appcolor.greyLight,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Text(
                  '4.5',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFF2AE2E),
                  ),
                ),
                RatingBar.builder(
                  initialRating: 2.5,
                  minRating: 1,
                  direction: Axis.horizontal,
                  allowHalfRating: true,
                  itemCount: 5,
                  itemSize: 18,
                  glow: false,
                  unratedColor: Appcolor.greyLight,
                  ignoreGestures: true,
                  itemBuilder: (context, _) =>
                      Icon(Iconsax.star1, color: Color(0xFFF2AE2E)),
                  onRatingUpdate: (rating) {},
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
