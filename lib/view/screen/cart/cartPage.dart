import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/screen/cart/widgets/acceptedCart.dart';
import 'package:e_commerce/view/screen/cart/widgets/cartItems.dart';
import 'package:e_commerce/view/screen/cart/widgets/cartSummary.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(top: 30, left: 15, right: 15),
        child: ListView(
          children: [
            AcceptedCart(),
            CartItems(),
            CartSummary(),
            Boxtext(
              color: Appcolor.secondary,
              ontapfun: () {
                context.goNamed(AppRoutes.checkoutPage);
              },
              text: 'Proceed To Checkout',
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
