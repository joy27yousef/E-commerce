import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';

class ProductAddtoCart extends StatelessWidget {
  const ProductAddtoCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(Icons.add, color: Appcolor.greyLight),
                  ),
                ),
                SizedBox(width: 15),
                Text(
                  '2',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    fontSize: 20,
                    color: Appcolor.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                SizedBox(width: 15),
                InkWell(
                  borderRadius: BorderRadius.circular(10),
                  child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(Icons.remove, color: Appcolor.greyLight),
                  ),
                ),
              ],
            ),
            SizedBox(width: 60),

            Expanded(
              child: SizedBox(
                height: 53,
                child: Boxtext(
                  color: Appcolor.secondary,
                  ontapfun: () {},
                  text: 'Add To Cart',
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
