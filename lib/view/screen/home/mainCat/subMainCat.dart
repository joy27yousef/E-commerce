import 'package:e_commerce/controller/home/categoryController.dart';
import 'package:e_commerce/core/api/AppEndpoint.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/data/models/home/categoriesModel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class SubMainCat extends StatelessWidget {
  final int categoryId;
  final CategoryController controller = Get.find();

  SubMainCat({super.key, required this.categoryId});

  CategoriesDataModel? findCategoryById(
    List<CategoriesDataModel> categories,
    int id,
  ) {
    for (final cat in categories) {
      if (cat.categoryId == id) return cat;
      final found = findCategoryById(cat.childs, id);
      if (found != null) return found;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final parentCategory = findCategoryById(controller.categories, categoryId);

    if (parentCategory == null) {
      return Scaffold(
        body: Center(
          child: Text(
            'Category not found',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
      );
    }

    final subCategories = parentCategory.childs;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Text(
              'Discover Our Collection',
              style: Theme.of(
                context,
              ).textTheme.titleLarge!.copyWith(fontSize: 20),
            ),
            const SizedBox(height: 30),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: subCategories.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 30,
                childAspectRatio: 0.85,
              ),
              itemBuilder: (context, i) {
                final category = subCategories[i];
                return InkWell(
                  onTap: () {
                    if (category.childs.isEmpty) {
                      context.pushNamed(AppRoutes.mainCat);
                    } else {
                      context.pushNamed(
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
                          textAlign: TextAlign.center,
                          softWrap: true,
                          overflow: TextOverflow.clip,
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(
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
          ],
        ),
      ),
    );
  }
}
