import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:flutter/material.dart';

class ChangeemailInput extends StatelessWidget {
  const ChangeemailInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20),
          Text(
            'Current Email ',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
          ),
          SizedBox(height: 10),
          TextFormGen(
            fillcolor: true,
            hint: '',
            lable: 'current_email@example.com',
            typekey: TextInputType.text,
          ),
          SizedBox(height: 20),
          Text(
            'New Email ',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
          ),
          SizedBox(height: 10),
          TextFormGen(
            hint: '',
            lable: 'Enter your new email address',
            typekey: TextInputType.text,
          ),
          SizedBox(height: 20),
          Text(
            'Password',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
          ),
          SizedBox(height: 10),
          TextFormGen(
            hint: 'Password ',
            lable: '****************',
            typekey: TextInputType.text,
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
