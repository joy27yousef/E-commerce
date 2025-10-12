import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:e_commerce/view/widgets/dropdownGen.dart';
import 'package:flutter/material.dart';
import 'package:group_radio_button/group_radio_button.dart';

class ShippingAdress extends StatelessWidget {
  ShippingAdress({super.key});
  final String _singleValue = "Text alignment right";

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Shipping Address',
          style: Theme.of(
            context,
          ).textTheme.bodySmall!.copyWith(color: Appcolor.secondary),
        ),
        SizedBox(height: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            RadioButton(
              description: "Saved Addresses",
              value: "Text alignment right",
              groupValue: _singleValue,
              onChanged: (value) {},
              activeColor: Appcolor.mainLight,
              textStyle: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: Appcolor.black),
            ),
            SizedBox(height: 10),

            DropdownGen(
              hint: 'Standard Shipping',
              items: [],
              onChanged: (value) {},
            ),
            SizedBox(height: 10),

            RadioButton(
              description: "Enter a New Address",
              value: "Text alignment right",
              groupValue: _singleValue,
              onChanged: (value) {},
              activeColor: Appcolor.mainLight,
              textStyle: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: Appcolor.black),
            ),
            Container(height: 205, color: Colors.grey),
            SizedBox(height: 20),
            Text(
              'Full Address',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 12,
                color: Appcolor.black,
              ),
            ),
            SizedBox(height: 10),

            TextFormGen(
              hint: '',
              lable: 'Street Address',
              typekey: TextInputType.text,
            ),
          ],
        ),
        SizedBox(height: 40),
      ],
    );
  }
}
