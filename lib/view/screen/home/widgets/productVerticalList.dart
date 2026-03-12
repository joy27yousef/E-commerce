import 'package:e_commerce/core/api/AppEndpoint.dart';
import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/data/models/home/paginatedProductsModel.dart';
import 'package:e_commerce/view/screen/favorites/widgets/like.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProductVerticalList extends StatelessWidget {
  final List<Product> products;

  ProductVerticalList({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 5,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 20,
            mainAxisSpacing: 30,
            childAspectRatio: 0.57,
          ),
          itemBuilder: (context, i) {
            final product = products[i];
            return InkWell(
              onTap: () {
                context.pushNamed(AppRoutes.productPage);
              },
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                height: 277,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            image: DecorationImage(
                              // image: NetworkImage(
                              //   '${AppEndpoint.storage}${product.mediaPath}',
                              // ),
                              image: AssetImage(Appimages.about1),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 8,
                          left: 8,
                          child: Container(
                            height: 32,
                            width: 56,
                            decoration: BoxDecoration(
                              color: Appcolor.lightScondary,
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Center(
                              child: Text(
                                '-25%',
                                style: Theme.of(context).textTheme.titleLarge!
                                    .copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: Colors.white,
                                    ),
                              ),
                            ),
                          ),
                        ),
                        Like(),
                      ],
                    ),

                    Text(
                      'product.title',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontSize: 14,
                        color: Appcolor.black,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    Text(
                      '{product.originPrice} USD',
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontSize: 14,
                        color: Appcolor.black,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
