import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/data/remote/static.dart';
import 'package:e_commerce/view/widgets/titleAndViewall.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Categories extends StatelessWidget {
  const Categories({super.key});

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
            itemCount: categoryName.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, i) => Container(
              height: 92,
              width: 72,
              margin: EdgeInsets.only(right: 8),
              child: InkWell(
                onTap: () {
                  context.goNamed(AppRoutes.mainCat);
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
                          image: AssetImage(categoryImage[i]),
                        ),
                      ),
                    ),
                    SizedBox(height: 11),
                    Text(
                      categoryName[i],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall!.copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
