import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:e_commerce/data/remote/static.dart';
import 'package:flutter/material.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Size',
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Appcolor.mainLight,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 100,
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 8,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 5,
              crossAxisSpacing: 7,
              mainAxisSpacing: 10,
              childAspectRatio: 1.5,
            ),
            itemBuilder: (context, i) => Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Center(
                child: Text(
                  '40',
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(color: Appcolor.black),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 25),

        Text(
          'Colors',
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Appcolor.mainLight,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 140,
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 8,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 5,
              crossAxisSpacing: 7,
              mainAxisSpacing: 10,
            ),
            itemBuilder: (context, i) => Container(
              decoration: BoxDecoration(
                color: Colors.pink.shade200,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: Colors.grey.shade300),
              ),
            ),
          ),
        ),

        const SizedBox(height: 25),

        Text(
          'Product Description:',
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Appcolor.mainLight,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          """Elevate your living space with our Luxe Velvet Blackout Curtains. These curtains are crafted from premium polyester velvet, offering a luxurious feel and effective light-blocking. Perfect for bedrooms, living rooms, and home theaters, they help create a cozy and private atmosphere.

Available in a variety of rich colors and sizes, these curtains add a touch of elegance to any room while providing the practicality of thermal insulation and noise reduction.""",
          style: Theme.of(context).textTheme.bodySmall,
          textAlign: TextAlign.justify,
        ),
        const SizedBox(height: 25),

        Text(
          'Brand',
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Appcolor.mainLight,
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            itemBuilder: (context, i) => Container(
              width: 133,
              margin: EdgeInsets.only(right: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(4)),
                border: Border.all(color: Colors.grey.shade300, width: 0.5),
              ),
              child: Center(child: Image.asset(Appimages.brand)),
            ),
          ),
        ),
        const SizedBox(height: 25),
        SizedBox(
          height: 30,
          child: ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            scrollDirection: Axis.horizontal,
            itemCount: cartAccepted.length,
            itemBuilder: (context, i) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Image.asset(cartAccepted[i], width: 52),
            ),
          ),
        ),
        const SizedBox(height: 25),
      ],
    );
  }
}
