import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/screen/cart/checkout/personalInfo/widgets/inputPersonal.dart';
import 'package:e_commerce/view/screen/cart/checkout/widgets/bottomBox.dart';
import 'package:e_commerce/view/screen/cart/checkout/widgets/topScroll.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CheckoutPersonalDetails extends StatelessWidget {
  const CheckoutPersonalDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 30),
        child: ListView(
          children: [
            TopScroll(tab: 0),
            InputPersonal(),
            Bottombox(
              ontapfun: () {
                context.goNamed(AppRoutes.shippingPage);
              },
            ),
          ],
        ),
      ),
    );
  }
}
