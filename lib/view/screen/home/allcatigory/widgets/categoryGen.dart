import 'package:e_commerce/controller/home/categoryController.dart';
import 'package:e_commerce/core/api/AppEndpoint.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class CategoryGen extends StatelessWidget {
  CategoryGen({super.key});
  final CategoryController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: controller.categories.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 30,
            childAspectRatio: 0.85,
          ),
          itemBuilder: (context, i) {
            final category = controller.categories[i];

            return InkWell(
              onTap: () {
                if (category.childs.isEmpty) {
                  context.pushNamed(AppRoutes.mainCat);
                } else {
                  context.goNamed(
                    AppRoutes.subMainCat,
                    extra: category.categoryId,
                  );
                }
              },
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                height: 143,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      height: 90,
                      width: 90,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(8),
                        ),
                        image: DecorationImage(
                          fit: BoxFit.cover,
                          image: NetworkImage(
                            '${AppEndpoint.storage}${category.logo}',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      category.title,
                      textAlign: TextAlign.start,
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),

        SizedBox(height: 22),
      ],
    );
  }
}
