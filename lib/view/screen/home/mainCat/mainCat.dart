import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/screen/home/mainCat/widgets/productinCat.dart';
import 'package:flutter/material.dart';

class MainCat extends StatelessWidget {
  const MainCat({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: ListView(
          children: [
            Text(
              'Products',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Appcolor.black,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 25),
            Productincat(),
          ],
        ),
      ),
    );
  }
}
