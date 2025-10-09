// ignore_for_file: sort_child_properties_last

import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';

class ProfileList extends StatelessWidget {
  const ProfileList({
    super.key,
    required this.text,
    required this.icon,
    required this.onTap,
    this.withdivider = true,
  });

  final String text;
  final bool withdivider;
  final Icon icon;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          minTileHeight: 70,
          leading: icon,
          title: Text(
            text,
            style: Theme.of(
              context,
            ).textTheme.headlineMedium!.copyWith(color: Appcolor.black),
          ),
          trailing: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(
              height: 40,
              width: 40,
              child: Center(
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Appcolor.greyLight,
                ),
              ),
            ),
          ),
        ),

        if (withdivider) Divider(height: 1, color: Colors.grey.shade200),
      ],
    );
  }
}
