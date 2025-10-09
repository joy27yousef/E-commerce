import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/screen/userProfile/paymentMethods/widgets/cards.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PaymentMethodsPage extends StatelessWidget {
  const PaymentMethodsPage({super.key});

  static final ValueNotifier<String?> selectedPaymentMethod =
      ValueNotifier<String?>(null);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Cards(),

              Boxtext(
                color: Appcolor.mainLight,
                ontapfun: () {
                  context.goNamed(AppRoutes.addCardPage);
                },
                text: 'Add New Card',
              ),
              const SizedBox(height: 15),
              Boxtext(
                color: Appcolor.secondary,
                ontapfun: () {},
                text: 'Save Changes',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
