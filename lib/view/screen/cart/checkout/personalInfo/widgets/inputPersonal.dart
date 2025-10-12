import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:flutter/material.dart';

class InputPersonal extends StatelessWidget {
  const InputPersonal({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 40),
        Text(
          'Personal Details',
          style: Theme.of(
            context,
          ).textTheme.bodySmall!.copyWith(color: Appcolor.secondary),
        ),
        SizedBox(height: 20),
        Text(
          'First Name ',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
        ),
        SizedBox(height: 10),
        TextFormGen(
          hint: 'name',
          lable: 'Your Name',
          typekey: TextInputType.text,
        ),
        SizedBox(height: 20),
        Text(
          'Last Name',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
        ),
        SizedBox(height: 10),
        TextFormGen(
          hint: '',
          lable: 'Your Last Name',
          typekey: TextInputType.text,
        ),
        SizedBox(height: 20),
        Text(
          'Phone Number',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
        ),
        SizedBox(height: 10),
        TextFormGen(
          hint: 'number',
          lable: '9-digit number',
          typekey: TextInputType.number,
        ),
        SizedBox(height: 20),
        Text(
          'State / Province',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
        ),
        SizedBox(height: 10),
        TextFormGen(
          hint: '',
          lable: 'ex: Lombardy',
          typekey: TextInputType.text,
        ),
        SizedBox(height: 20),
        Text(
          'City',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
        ),
        SizedBox(height: 10),
        TextFormGen(hint: '', lable: 'ex: Milan', typekey: TextInputType.text),
        SizedBox(height: 20),
        Text(
          'Zip Code',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
        ),
        SizedBox(height: 10),
        TextFormGen(hint: '', lable: '', typekey: TextInputType.text),
        SizedBox(height: 20),
      ],
    );
  }
}
