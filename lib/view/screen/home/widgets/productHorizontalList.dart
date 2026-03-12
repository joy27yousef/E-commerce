import 'package:e_commerce/core/api/AppEndpoint.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/data/models/home/paginatedProductsModel.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProductHorizontalList extends StatelessWidget {
  final List<Product> products;
  final Function(Product)? onTap;
  const ProductHorizontalList({super.key, required this.products, this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: products.length,
        itemBuilder: (context, i) {
          final product = products[i];
          return InkWell(
            onTap: () {
              context.pushNamed(AppRoutes.productPage);
            },
            borderRadius: BorderRadius.circular(20),
            child: Container(
              height: 265,
              width: 153,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(6)),
                color: const Color.fromARGB(255, 251, 251, 251),
              ),
              margin: EdgeInsets.only(right: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 202,
                    width: 160,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(
                          '${AppEndpoint.storage}${product.mediaPath}',
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    product.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.copyWith(fontSize: 13),
                  ),

                  SizedBox(height: 5),
                  Text(
                    product.finalPrice,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
