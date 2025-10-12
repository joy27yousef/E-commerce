import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/screen/cart/checkout/shippingPage/widgets/shippingAdress.dart';
import 'package:e_commerce/view/screen/cart/checkout/shippingPage/widgets/shippingCost.dart';
import 'package:e_commerce/view/screen/cart/checkout/shippingPage/widgets/shippingDetails.dart';
import 'package:e_commerce/view/screen/cart/checkout/widgets/bottomBox.dart';
import 'package:e_commerce/view/screen/cart/checkout/widgets/topScroll.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ShippingPage extends StatelessWidget {
  ShippingPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 30),
        child: ListView(
          children: [
            TopScroll(tab: 1),
            ShippingDetails(),
            ShippingAdress(),
            ShippingCost(),
            Bottombox(
              ontapfun: () {
                context.pushNamed(AppRoutes.paymentPage);
              },
            ),
          ],
        ),
      ),
    );
  }
}
