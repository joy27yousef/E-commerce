import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:flutter/material.dart';

class EditProfileOptions extends StatelessWidget {
  const EditProfileOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Email", style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 5),

        TextFormGen(
          hint: 'email',
          lable: 'example',
          typekey: TextInputType.emailAddress,
        ),
        const SizedBox(height: 20),
        // name
        Text("Full Name", style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 5),

        TextFormGen(
          hint: ' Name',
          lable: 'Your Name',
          typekey: TextInputType.name,
        ),
        // age
        const SizedBox(height: 20),

        Text("Date of Birth", style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 5),

        TextFormGen(
          hint: ' date',
          lable: '27/10/2003',
          typekey: TextInputType.datetime,
        ),
        // Gender
        const SizedBox(height: 20),

        Text(" Gender", style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.radio_button_checked,
                  color: Appcolor.mainLight,
                  size: 20,
                ),
                SizedBox(width: 6),
                Text(
                  "Male",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(color: Appcolor.darkGray),
                ),
              ],
            ),
            SizedBox(width: 15),
            Row(
              children: [
                Icon(
                  Icons.radio_button_unchecked,
                  color: Colors.grey,
                  size: 20,
                ),
                SizedBox(width: 6),
                Text(
                  "Female",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(color: Appcolor.darkGray),
                ),
              ],
            ),
            SizedBox(width: 15),
            Row(
              children: [
                Icon(
                  Icons.radio_button_unchecked,
                  color: Colors.grey,
                  size: 20,
                ),
                SizedBox(width: 6),
                Text(
                  "Prefer not to say",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium!.copyWith(color: Appcolor.darkGray),
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
