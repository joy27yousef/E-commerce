import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class NewadressMap extends StatelessWidget {
  const NewadressMap({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Address Title',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
          ),
          SizedBox(height: 15),
          TextFormGen(hint: '', lable: 'Home', typekey: TextInputType.name),
          SizedBox(height: 20),
          Text(
            'Map',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
          ),
          SizedBox(height: 15),
          Container(
            height: 210,
            width: 360,
            decoration: BoxDecoration(
              color: Appcolor.greyLight,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          SizedBox(height: 12),

          ListTile(
            leading: Icon(Iconsax.location5, color: Appcolor.darkGray),
            title: Text(
              'Suite 756 031 Ines Riverway, Rhiannonchester',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(color: Appcolor.darkGray),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Checkbox(value: true, onChanged: null),
              Text(
                "Make Default Address",
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium!.copyWith(color: Appcolor.black),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
