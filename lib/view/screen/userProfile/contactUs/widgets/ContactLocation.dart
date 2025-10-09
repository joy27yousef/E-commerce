import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';

class ContactLocation extends StatelessWidget {
  const ContactLocation({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          leading: Icon(Icons.location_pin),
          title: Text(
            'Location',
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              color: Appcolor.black,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          subtitle: Text(
            '2972 Westheimer Rd. Santa Ana, Illinois 85486',
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              color: Appcolor.darkGray,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),

        ListTile(
          leading: Icon(Icons.email_rounded),
          title: Text(
            'Email',
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              color: Appcolor.black,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          subtitle: Text(
            'alma.lawson@example.com',
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              color: Appcolor.darkGray,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        ListTile(
          leading: Icon(Icons.phone),
          title: Text(
            'Phone',
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              color: Appcolor.black,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          subtitle: Text(
            '(+33)7 00 55 59 27',
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              color: Appcolor.darkGray,
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        SizedBox(height: 20),
        Container(height: 220, color: Colors.grey),
        SizedBox(height: 60),
      ],
    );
  }
}
