import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:flutter/material.dart';

class Product extends StatelessWidget {
  const Product({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      child: ListView.builder(
        itemCount: 5,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, i) => Container(
          height: 280,
          width: 160,
          decoration: BoxDecoration(
            color: Color(0xFFF8F8F8),
            borderRadius: BorderRadius.all(Radius.circular(6)),
          ),
          margin: EdgeInsets.only(right: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 202,
                width: 160,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(8)),
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage(Appimages.product),
                  ),
                ),
              ),
              SizedBox(height: 5),
              Text(
                'Samsung Galaxy S24 Ultra Dual Sim',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium!.copyWith(fontSize: 14),
              ),
              SizedBox(height: 5),
              Text(
                '12 USD',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
