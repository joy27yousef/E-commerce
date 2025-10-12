import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:iconsax/iconsax.dart';

class CartItems extends StatelessWidget {
  const CartItems({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Cart Items',
          style: Theme.of(
            context,
          ).textTheme.titleLarge!.copyWith(fontSize: 16, color: Appcolor.black),
        ),
        SizedBox(height: 25),
        Container(
          height: 203,
          padding: EdgeInsets.all(8),
          margin: EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: Color(0xFFF8F8F8),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Column(
                children: [
                  Container(
                    width: 120,
                    height: 143,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      image: DecorationImage(
                        fit: BoxFit.cover,

                        image: AssetImage(Appimages.product),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          height: 26,
                          width: 26,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Icon(Icons.add, color: Appcolor.greyLight),
                        ),
                      ),
                      SizedBox(width: 27),
                      Text(
                        '2',
                        style: Theme.of(context).textTheme.titleLarge!.copyWith(
                          fontSize: 20,
                          color: Appcolor.black,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      SizedBox(width: 30),
                      InkWell(
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          height: 26,
                          width: 26,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Icon(Icons.remove, color: Appcolor.greyLight),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      'Cozy Comfort SweaterCozy Comfort Sweater',
                      softWrap: true,
                      overflow: TextOverflow.clip,
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Appcolor.black,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          'Price:',
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(
                                fontSize: 12,
                                color: Appcolor.black,
                                fontWeight: FontWeight.w400,
                              ),
                        ),
                        SizedBox(width: 8),
                        Text(
                          '\$152',
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(
                                fontSize: 16,
                                color: Appcolor.black,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          'Color:',
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(
                                fontSize: 12,
                                color: Appcolor.black,
                                fontWeight: FontWeight.w400,
                              ),
                        ),
                        SizedBox(width: 8),
                        Container(
                          height: 16,
                          width: 16,
                          decoration: BoxDecoration(
                            color: Appcolor.mainLight,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          'Size:',
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(
                                fontSize: 12,
                                color: Appcolor.black,
                                fontWeight: FontWeight.w400,
                              ),
                        ),
                        SizedBox(width: 8),
                        Text(
                          '36',
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(
                                fontSize: 16,
                                color: Appcolor.black,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text(
                          'Subtotal:',
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(
                                fontSize: 12,
                                color: Appcolor.black,
                                fontWeight: FontWeight.w700,
                              ),
                        ),
                        SizedBox(width: 8),
                        Text(
                          '\$152',
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(
                                fontSize: 18,
                                color: Appcolor.black,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Iconsax.edit_2,
                              size: 20,
                              color: Appcolor.mainLight,
                            ),
                            SizedBox(width: 5),
                            Text(
                              'Edit',
                              style: Theme.of(context).textTheme.titleLarge!
                                  .copyWith(
                                    fontSize: 16,
                                    color: Appcolor.mainLight,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ],
                        ),
                        SizedBox(width: 15),
                        Row(
                          children: [
                            Icon(
                              FontAwesomeIcons.trashCan,
                              size: 20,
                              color: Appcolor.warning,
                            ),
                            SizedBox(width: 5),
                            Text(
                              'Delete',
                              style: Theme.of(context).textTheme.titleLarge!
                                  .copyWith(
                                    fontSize: 16,
                                    color: Appcolor.warning,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
