import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ContactFollowus extends StatelessWidget {
  ContactFollowus({super.key});
  List icons = [
    Icon(FontAwesomeIcons.instagramSquare, color: Appcolor.black),
    Icon(FontAwesomeIcons.facebookSquare, color: Appcolor.black),
    Icon(FontAwesomeIcons.twitterSquare, color: Appcolor.black),
    Icon(FontAwesomeIcons.snapchatSquare, color: Appcolor.black),
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Follow Us',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Appcolor.black,
                fontSize: 22,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(width: 95),
            Expanded(
              child: SizedBox(
                height: 30,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: icons.length,
                  itemBuilder: (context, i) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    child: icons[i],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
