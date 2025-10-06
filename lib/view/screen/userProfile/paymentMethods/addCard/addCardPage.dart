import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:e_commerce/view/widgets/appBartitle.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:e_commerce/view/widgets/dropDownGen.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class AddCardPage extends StatelessWidget {
  const AddCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppbarTitle(),
        toolbarHeight: 85,
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Text(
              'Card Number',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
            ),
            SizedBox(height: 10),
            TextFormGen(
              hint: 'Card Number',
              lable: 'xxxx xxxx xxxx xxxx',
              typekey: TextInputType.number,
            ),
            SizedBox(height: 20),
            Text(
              'Expires ',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
            ),
            SizedBox(height: 10),
            TextFormGen(
              hint: 'Expires',
              lable: '12/1/2020',
              typekey: TextInputType.datetime,
              iconform: Icon(Iconsax.calendar, color: Appcolor.greyLight),
            ),
            SizedBox(height: 20),

            Text(
              'Card Number',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
            ),
            SizedBox(height: 10),
            TextFormGen(
              hint: 'Expires',
              lable: 'lable',
              typekey: TextInputType.datetime,
            ),
            SizedBox(height: 20),
            Text(
              'Card Type',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
            ),
            SizedBox(height: 10),

            DropdownGen(
              hint: "Select Category ..",
              items: ["USA", "Canada", "Germany", "Jordan"],
              // selectedValue: selectedCountry,
              onChanged: (value) {},
            ),
            SizedBox(height: 100),
            Boxtext(
              color: Appcolor.secondary,
              ontapfun: () {},
              text: 'Save Card',
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
