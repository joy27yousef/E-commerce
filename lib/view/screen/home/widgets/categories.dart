import 'package:e_commerce/controller/home/categoryController.dart';
import 'package:e_commerce/core/api/AppEndpoint.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/widgets/titleAndViewall.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class Categories extends StatelessWidget {
  Categories({super.key});
  CategoryController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TitleAndViewall(
          text: 'Categories',
          onTap: () {
            context.goNamed(AppRoutes.allCategories);
          },
        ),
        SizedBox(height: 24),
        SizedBox(
          height: 100,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: controller.categories.length,
            scrollDirection: Axis.horizontal,

            itemBuilder: (context, i) {
              final category = controller.categories[i];
              return Container(
                height: 92,
                width: 72,
                margin: EdgeInsets.only(right: 8),
                child: InkWell(
                  onTap: () {
                    if (category.childs.isEmpty) {
                      context.goNamed(AppRoutes.mainCat);
                    } else {
                      context.goNamed(
                        AppRoutes.subMainCat,
                        extra: category.categoryId,
                      );
                    }
                  },

                  borderRadius: BorderRadius.circular(10),
                  child: Column(
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          image: DecorationImage(
                            fit: BoxFit.cover,
                            image: NetworkImage(
                              '${AppEndpoint.storage}${category.logo}',
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 11),
                      Text(
                        category.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall!.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
