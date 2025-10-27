import 'package:e_commerce/controller/home/categoryController.dart';
import 'package:e_commerce/core/constant/AppColor.dart' show Appcolor;
import 'package:e_commerce/view/screen/home/allcatigory/widgets/categoryGen.dart';
import 'package:e_commerce/view/screen/home/widgets/productImage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class AllCategories extends StatelessWidget {
  AllCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Appcolor.background,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        leadingWidth: 20,
        leading: BackButton(
          color: Appcolor.black,
          onPressed: () {
            context.pop();
          },
        ),

        backgroundColor: Appcolor.background,
        title: Text(
          'Categories',
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: ListView(
          children: [CategoryGen(), Productimage(), SizedBox(height: 50)],
        ),
      ),
    );
  }
}
