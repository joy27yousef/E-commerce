import 'package:e_commerce/core/constant/AppColor.dart' show Appcolor;
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:flutter/material.dart';


class AllCategories extends StatelessWidget {
  const AllCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolor.background,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leadingWidth: 20,
        leading: BackButton(color: Appcolor.black),
        backgroundColor: Appcolor.background,
        title: Text(
          'Categories',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 18,
            color: Appcolor.black,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: 7,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 23,
            mainAxisSpacing: 42,
            childAspectRatio: 0.65,
          ),
          itemBuilder: (context, i) => Column(
            children: [
              Container(
                height: 90,
                width: 90,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(8)),
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage(Appimages.cat1),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Health & Beauty ',
                textAlign: TextAlign.center,
                softWrap: true,
                overflow: TextOverflow.clip,
                style: TextStyle(
                  fontSize: 13,
                  color: Appcolor.black,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
