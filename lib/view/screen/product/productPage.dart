import 'package:e_commerce/view/screen/product/widgets/productAddtoCart.dart';
import 'package:e_commerce/view/screen/product/widgets/productDetails.dart';
import 'package:e_commerce/view/screen/product/widgets/productImage.dart';
import 'package:e_commerce/view/screen/product/widgets/productMaininfo.dart';
import 'package:e_commerce/view/screen/product/widgets/productRelated.dart';
import 'package:e_commerce/view/screen/product/widgets/productReviews.dart';
import 'package:flutter/material.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          const ProductImage(),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ProductMaininfo(),
                const SizedBox(height: 25),
                ProductDetails(),
                ProductReviews(),
                ProductrRelated(),
                ProductAddtoCart(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
