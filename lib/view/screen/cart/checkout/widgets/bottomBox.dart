import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Bottombox extends StatelessWidget {
  final void Function() ontapfun;
  const Bottombox({super.key, required this.ontapfun});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Boxtext(
                color: Appcolor.greyLight,
                ontapfun: () {
                  context.pop();
                },
                text: 'Previous',
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Boxtext(
                color: Appcolor.secondary,
                ontapfun: ontapfun,
                text: 'Next',
              ),
            ),
          ],
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
