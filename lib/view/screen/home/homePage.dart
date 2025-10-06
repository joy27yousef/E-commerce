import 'package:e_commerce/controller/homePageController.dart'
    show HomePageController;
import 'package:e_commerce/view/screen/home/widgets/allProducts.dart';
import 'package:e_commerce/view/screen/home/widgets/banner.dart';
import 'package:e_commerce/view/screen/home/widgets/brands.dart';
import 'package:e_commerce/view/screen/home/widgets/categories.dart';
import 'package:e_commerce/view/widgets/appBartitle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  HomePageController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 85,
        automaticallyImplyLeading: false,
        title: AppbarTitle(),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 35,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  Text('data'),
                  Text('data'),
                  Text('data'),
                  Text('data'),
                ],
              ),
            ),
            BannerImages(),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Categories(),
                  SizedBox(height: 24),
                  AllProducts(),
                  Brands(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
