import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:flutter/material.dart';

class OrderdetailsList extends StatelessWidget {
  const OrderdetailsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          'Product List',
          style: Theme.of(
            context,
          ).textTheme.bodySmall!.copyWith(color: Appcolor.secondary),
        ),
        SizedBox(height: 15),
        ListView.builder(
          shrinkWrap: true,
          itemCount: 3,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, i) => Container(
            height: 90,
            margin: EdgeInsets.symmetric(vertical: 7.5),
            child: Row(
              children: [
                Container(
                  height: 90,
                  width: 75,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage(Appimages.product),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Product Name',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: Appcolor.mainLight,
                        ),
                      ),
                      Text(
                        'QTY: 1',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      Text(
                        '\$928.15',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 25),
      ],
    );
  }
}
