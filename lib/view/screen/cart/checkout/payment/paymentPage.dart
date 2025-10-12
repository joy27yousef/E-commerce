import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/screen/cart/checkout/widgets/topScroll.dart';
import 'package:flutter/material.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            TopScroll(tab: 2),
            SizedBox(height: 40),
            Text(
              'Shipping Details',
              style: Theme.of(
                context,
              ).textTheme.bodySmall!.copyWith(color: Appcolor.secondary),
            ),
          ],
        ),
      ),
    );
  }
}
