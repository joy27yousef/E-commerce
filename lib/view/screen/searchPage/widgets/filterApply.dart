import 'package:e_commerce/core/class/priceRange.dart';
import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:e_commerce/view/widgets/dropdownGen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';

void searchFilter(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Appcolor.background,
    enableDrag: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
    ),
    builder: (BuildContext context) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 30),
        height: 1000,
        child: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filter Results',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontSize: 18,
                    color: Appcolor.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                InkWell(
                  onTap: () => context.pop(),
                  borderRadius: BorderRadius.circular(10),
                  child: const Icon(
                    Icons.close_rounded,
                    color: Colors.black,
                    size: 25,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            Text(
              'Main Category',
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontSize: 16,
                color: Appcolor.black,
              ),
            ),
            const SizedBox(height: 10),

            DropdownGen(
              hint: 'Select Category ..',
              items: ['cat1', 'cat1', 'cat1', 'cat1'],
              onChanged: (x) {},
              color: Appcolor.shadeBlue,
            ),
            const SizedBox(height: 25),

            Text(
              'Sub-Category',
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontSize: 16,
                color: Appcolor.black,
              ),
            ),
            const SizedBox(height: 10),

            DropdownGen(
              hint: 'Select Category ..',
              items: ['cat1', 'cat1', 'cat1', 'cat1'],
              onChanged: (x) {},
              color: Appcolor.shadeBlue,
            ),
            const SizedBox(height: 25),

            Text(
              'Price Range',
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontSize: 16,
                color: Appcolor.black,
              ),
            ),
            const SizedBox(height: 10),
            PriceRangeStyled(),
            const SizedBox(height: 25),

            Text(
              'Brand',
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontSize: 16,
                color: Appcolor.black,
              ),
            ),
            const SizedBox(height: 10),

            DropdownGen(
              hint: 'Select Brand',
              items: ['cat1', 'cat1', 'cat1', 'cat1'],
              onChanged: (x) {},
              color: Appcolor.shadeBlue,
            ),
            const SizedBox(height: 25),

            Text(
              'Rating',
              style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontSize: 16,
                color: Appcolor.black,
              ),
            ),
            const SizedBox(height: 10),

            RatingBar.builder(
              initialRating: 2.5,
              minRating: 1,
              direction: Axis.horizontal,
              allowHalfRating: true,
              itemCount: 5,
              itemSize: 35,
              glow: false,
              unratedColor: Appcolor.greyLight,
              itemBuilder: (context, _) =>
                  Icon(Iconsax.star1, color: Appcolor.secondary),
              onRatingUpdate: (rating) => print(rating),
            ),
            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Boxtext(
                    color: Appcolor.greyLight,
                    ontapfun: () => context.pop(),
                    text: 'Clear Filter',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Boxtext(
                    color: Appcolor.mainLight,
                    ontapfun: () {},
                    text: 'Apply Filter',
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}
