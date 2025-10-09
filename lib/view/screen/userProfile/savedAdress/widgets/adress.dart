import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';

class Adress extends StatelessWidget {
  const Adress({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 35,
          width: 80,
          decoration: BoxDecoration(
            color: Appcolor.mainLight,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Center(
            child: Text(
              'Default',
              style: Theme.of(
                context,
              ).textTheme.bodySmall!.copyWith(color: Colors.white),
            ),
          ),
        ),
        const SizedBox(height: 20),
        // استبدل Expanded بـ SingleChildScrollView إذا كان المحتوى طويل
        SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Home',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '5799 58.. Street exit 8',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: Appcolor.darkGray,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Germany',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: Appcolor.darkGray,
                ),
              ),
              const SizedBox(height: 20),
              Divider(color: Appcolor.greyLight),
              const SizedBox(height: 20),
              Text(
                'Home',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '5799 58.. Street exit 8',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: Appcolor.darkGray,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Germany',
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: 16,
                  color: Appcolor.darkGray,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
