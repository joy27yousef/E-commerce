import 'package:e_commerce/controller/profile/faqController.dart';
import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FaqPage extends StatelessWidget {
  const FaqPage({super.key});

  @override
  Widget build(BuildContext context) {
    FaqController controller = Get.find();
    List filter = ['Ordering', 'Shipping', 'Returns', 'Account Management'];

    final List<Widget> faqContents = [
      _buildFaqSection(context, 'Ordering', [
        {
          'Q': 'How do I place an order?',
          'A': """*A: Placing an order is simple! Just follow these steps:
Browse our product catalog and click on the item you want to purchase.
Select the desired options (size, color, quantity, etc.).
Click "Add to Cart."
Review your cart and click "Proceed to Checkout."
Enter your shipping information and payment details.
Review your order one last time and click "Place Order."*""",
        },
        {
          'Q': 'Q: What payment methods do you accept?',
          'A':
              'A: We accept a variety of payment methods, including credit/debit cards (Visa, MasterCard, American Express), PayPal, and Apple Pay. Choose your preferred payment option during the checkout process.',
        },
      ]),
      _buildFaqSection(context, 'Shipping', [
        {
          'Q': 'How long does shipping take?',
          'A': 'Usually 3–5 business days.',
        },
        {
          'Q': 'Do you offer express shipping?',
          'A': 'Yes, at an additional cost.',
        },
      ]),
      _buildFaqSection(context, 'Returns', [
        {
          'Q': 'What is your return policy?',
          'A': 'Returns within 14 days are accepted.',
        },
        {
          'Q': 'Do I pay for return shipping?',
          'A': 'We cover the return cost.',
        },
      ]),
      _buildFaqSection(context, 'Account Management', [
        {
          'Q': 'How do I reset my password?',
          'A': 'Use “Forgot password” on the login screen.',
        },
        {'Q': 'Can I change my email?', 'A': 'Yes, from account settings.'},
      ]),
    ];

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
        child: ListView(
          children: [
            Text(
              'Frequently Asked Questions',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                fontSize: 18,
                color: Appcolor.mainLight,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Find answers to common queries about our business',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                fontSize: 14,
                color: Appcolor.black,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 35),

            SizedBox(
              height: 37,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: filter.length,
                itemBuilder: (context, i) => Obx(
                  () => InkWell(
                    onTap: () => controller.changeIndex(i),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: controller.currentIndex == i
                                ? Appcolor.secondary
                                : Colors.grey.shade300,
                            width: 2,
                          ),
                        ),
                      ),
                      child: Center(
                        child: Text(
                          filter[i],
                          style: Theme.of(context).textTheme.bodySmall!
                              .copyWith(
                                color: controller.currentIndex == i
                                    ? Appcolor.secondary
                                    : Appcolor.greyLight,
                              ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Obx(
              () => AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (Widget child, Animation<double> animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position:
                          Tween<Offset>(
                            begin: const Offset(0.1, 0),
                            end: Offset.zero,
                          ).animate(
                            CurvedAnimation(
                              parent: animation,
                              curve: Curves.easeInOut,
                            ),
                          ),
                      child: child,
                    ),
                  );
                },
                child: Container(
                  key: ValueKey(controller.currentIndex.value),
                  child: faqContents[controller.currentIndex.value],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildFaqSection(
    BuildContext context,
    String title,
    List<Map<String, String>> data,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: data
          .map(
            (item) => StatefulBuilder(
              builder: (context, setState) {
                bool isExpanded = false;

                return Theme(
                  data: Theme.of(
                    context,
                  ).copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    tilePadding: EdgeInsets.zero,
                    collapsedShape: const RoundedRectangleBorder(
                      side: BorderSide.none,
                    ),
                    shape: const RoundedRectangleBorder(side: BorderSide.none),
                    title: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Q: ${item['Q']!}",
                          style: Theme.of(context).textTheme.bodyMedium!
                              .copyWith(
                                fontWeight: FontWeight.w500,
                                color: Appcolor.black,
                              ),
                        ),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.only(top: 5),
                          height: isExpanded ? 2 : 0,
                          color: Appcolor.secondary.withOpacity(0.7),
                        ),
                      ],
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 8,
                        ),
                        child: Text(
                          item['A']!,
                          style: Theme.of(context).textTheme.bodySmall!
                              .copyWith(color: Appcolor.darkGray),
                        ),
                      ),
                    ],
                    onExpansionChanged: (expanded) {
                      setState(() => isExpanded = expanded);
                    },
                  ),
                );
              },
            ),
          )
          .toList(),
    );
  }
}
