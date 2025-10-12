import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CartSummary extends StatelessWidget {
  const CartSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 25),
        Text(
          'Cart Summary',
          style: Theme.of(
            context,
          ).textTheme.titleLarge!.copyWith(fontSize: 16, color: Appcolor.black),
        ),
        SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Subtotal',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.black,
                fontSize: 14,
              ),
            ),
            Text(
              '\$159.96',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.black,
                fontSize: 14,
              ),
            ),
          ],
        ),
        SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Coupon',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.black,
                fontSize: 14,
              ),
            ),
            Text(
              '\$12',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.black,
                fontSize: 14,
              ),
            ),
          ],
        ),
        SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Tax',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.black,
                fontSize: 14,
              ),
            ),
            Text(
              '(7%) \$11.19',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.black,
                fontSize: 14,
              ),
            ),
          ],
        ),
        SizedBox(height: 15),
        Divider(color: Colors.grey.shade300),
        SizedBox(height: 15),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Total',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.mainLight,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              '\$165.14',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.mainLight,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        SizedBox(height: 15),
        Row(
          children: [
            Expanded(
              child: TextFormGen(
                hint: '',
                lable: 'Coupon',
                typekey: TextInputType.text,
              ),
            ),
            const SizedBox(width: 10),
            Container(
              height: 56,
              width: 101,
              decoration: BoxDecoration(
                color: Appcolor.black,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  'Apply',
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 20),

        InkWell(
          onTap: () {
            showModalBottomSheet(
              context: context,
              backgroundColor: Appcolor.background,
              enableDrag: true,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),
              builder: (BuildContext context) {
                return Container(
                  padding: EdgeInsets.symmetric(vertical: 40, horizontal: 30),
                  height: 400,
                  child: ListView(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Coupon List',
                            style: Theme.of(context).textTheme.titleLarge!
                                .copyWith(
                                  fontSize: 18,
                                  color: Appcolor.black,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                          InkWell(
                            onTap: () {
                              context.pop();
                            },
                            borderRadius: BorderRadius.circular(10),
                            child: Center(
                              child: Icon(
                                Icons.close_rounded,
                                color: Appcolor.black,
                                size: 25,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 40),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                Appimages.coupon,
                                width: 28,
                                height: 28,
                              ),
                              SizedBox(width: 8),
                              Text(
                                '12BH15',
                                style: Theme.of(context).textTheme.titleLarge!
                                    .copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                    ),
                              ),
                              SizedBox(width: 8),
                              Text(
                                '(15%)',
                                style: Theme.of(context).textTheme.titleLarge!
                                    .copyWith(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Appcolor.secondary,
                                    ),
                              ),
                            ],
                          ),
                          Text(
                            'Apply',
                            style: Theme.of(context).textTheme.titleLarge!
                                .copyWith(
                                  fontSize: 18,
                                  color: Appcolor.mainLight,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          },
          borderRadius: BorderRadius.circular(15),
          child: Row(
            children: [
              Text(
                'Show Coupon List',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Appcolor.mainLight,
                ),
              ),
              SizedBox(width: 5),
              Icon(
                Icons.arrow_circle_right_outlined,
                color: Appcolor.mainLight,
                size: 16,
              ),
            ],
          ),
        ),
        SizedBox(height: 20),
      ],
    );
  }
}
