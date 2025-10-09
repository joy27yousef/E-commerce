import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:flutter/material.dart';

class ChangepassInput extends StatelessWidget {
  const ChangepassInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          SizedBox(height: 20),

          Text(
            'Old Password ',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
          ),
          SizedBox(height: 10),
          TextFormGen(
            hint: 'Password',
            lable: '****************',
            typekey: TextInputType.text,
          ),
          SizedBox(height: 20),
          Text(
            'New Password ',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
          ),
          SizedBox(height: 10),
          TextFormGen(
            hint: 'Password',
            lable: '****************',
            typekey: TextInputType.text,
          ),
          SizedBox(height: 20),
          Text(
            'Confirm Password',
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
