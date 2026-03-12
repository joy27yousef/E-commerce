import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/screen/home/widgets/product.dart';
import 'package:flutter/material.dart';

class ProductrRelated extends StatelessWidget {
  const ProductrRelated({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Related Products',
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Appcolor.mainLight,
          ),
        ),
        const SizedBox(height: 10),
        // Product(),
        const SizedBox(height: 40),
      ],
    );
  }
}
