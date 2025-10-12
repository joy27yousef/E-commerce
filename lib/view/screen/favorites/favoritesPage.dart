import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/screen/favorites/widgets/like.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 30),
        child: ListView(
          children: [
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
              ),
              itemCount: 7,
              itemBuilder: (context, i) {
                return InkWell(
                  onTap: () {
                    context.pushNamed(AppRoutes.productPage);
                  },
                  borderRadius: BorderRadius.circular(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          Container(
                            height: 170,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade400),
                              borderRadius: BorderRadius.circular(8),
                              image: const DecorationImage(
                                fit: BoxFit.cover,
                                image: AssetImage(Appimages.product),
                              ),
                            ),
                          ),
                          Like(),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Product Title',
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 14,
                          color: Appcolor.black,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '30 USD',
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 14,
                          color: Appcolor.secondary,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
