import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppImages.dart';
import 'package:e_commerce/core/constant/AppRoutes.dart';
import 'package:e_commerce/view/widgets/appBartitle.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PaymentMethodsPage extends StatelessWidget {
  const PaymentMethodsPage({super.key});

  static final ValueNotifier<String?> selectedPaymentMethod =
      ValueNotifier<String?>(null);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 85,
        automaticallyImplyLeading: false,
        title: AppbarTitle(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select the top up payment method you want to use',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.secondary,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 20),

            Expanded(
              child: ValueListenableBuilder<String?>(
                valueListenable: selectedPaymentMethod,
                builder: (context, value, _) {
                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        _buildDismissiblePaymentMethod(
                          context,
                          value: "MasterCard",
                          image: Appimages.money,
                          title: "MasterCard",
                          groupValue: value,
                        ),
                        _buildDismissiblePaymentMethod(
                          context,
                          value: "PayPal",
                          image: Appimages.paypal,
                          title: "PayPal",
                          groupValue: value,
                        ),
                        _buildDismissiblePaymentMethod(
                          context,
                          value: "Apple Pay",
                          image: Appimages.applepay,
                          title: "Apple Pay",
                          groupValue: value,
                        ),
                        _buildDismissiblePaymentMethod(
                          context,
                          value: "Google Pay",
                          image: Appimages.googlepay,
                          title: "Google Pay",
                          groupValue: value,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
            Boxtext(
              color: Appcolor.mainLight,
              ontapfun: () {
                Get.toNamed(AppRoutes.addCardPage);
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
    );
  }

  Widget _buildDismissiblePaymentMethod(
    BuildContext context, {
    required String value,
    required String image,
    required String title,
    required String? groupValue,
  }) {
    return Dismissible(
      key: Key(value),
      direction: DismissDirection.endToStart,
      onDismissed: (direction) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('$title removed')));
      },
      background: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          color: Appcolor.warning,
          borderRadius: BorderRadius.circular(8),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(width: 1, color: Colors.grey.shade200),
        ),
        child: ListTile(
          leading: Image.asset(image, width: 30),
          title: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: 18,
            ),
          ),
          trailing: Radio<String>(
            value: value,
            groupValue: groupValue,
            onChanged: (String? newValue) {
              selectedPaymentMethod.value = newValue;
            },
          ),
        ),
      ),
    );
  }
}
