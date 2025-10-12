import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:e_commerce/view/screen/searchPage/widgets/filterApply.dart';
import 'package:flutter/material.dart';

class SearchFilter extends StatelessWidget {
  const SearchFilter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Products',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 18,
                color: Appcolor.black,
              ),
            ),
            InkWell(
              onTap: () {
                searchFilter(context);
              },
              borderRadius: BorderRadius.circular(15),
              child: Image.asset(Appimages.filter, width: 25, height: 25),
            ),
          ],
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
