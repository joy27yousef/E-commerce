import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    List text = [
      'Create an account',
      'Subscribe to our newsletter',
      'Make a purchase',
      'Contact us for support',
    ];
    List text2 = [
      'Personalizing your experience',
      'Processing transactions',
      'Sending periodic emails',
      'Improving our website and services',
      'Responding to customer inquiries and support requests',
    ];
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
        child: ListView(
          children: [
            Text(
              'Our Privacy Policy',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: 10),
            Text(
              'Last Updated: 13/12/2023',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.secondary,
                fontSize: 14,
              ),
            ),
            SizedBox(height: 30),
            Text(
              "Welcome to E-commerce's Privacy Policy. Your privacy is important to us, and we are committed to protecting your personal information. This Privacy Policy explains how we collect, use, disclose, and safeguard your data when you visit our website or use our services.",
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                fontSize: 14,
                color: Appcolor.black,
              ),
              textAlign: TextAlign.justify,
            ),
            SizedBox(height: 25),
            Text(
              'Information We Collect',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: 10),
            Text(
              'Personal Information',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.secondary,
                fontSize: 14,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'We may collect personal information that you voluntarily provide, such as your name, email address, and phone number, when you:',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.black,
                fontSize: 14,
              ),
              textAlign: TextAlign.justify,
            ),
            SizedBox(height: 8),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: text.length,
              itemBuilder: (context, i) => Row(
                children: [
                  Container(
                    height: 5,
                    width: 5,
                    decoration: BoxDecoration(
                      color: Appcolor.black,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  SizedBox(width: 5),
                  Text(
                    text[i],
                    style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      color: Appcolor.black,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Text(
              'Non-Personal Information',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.secondary,
                fontSize: 14,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "We also collect non-personal information, such as your IP address, browser type, and device information, to enhance the user experience and analyze website usage.",
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                fontSize: 14,
                color: Appcolor.black,
              ),
              textAlign: TextAlign.justify,
            ),
            SizedBox(height: 30),
            Text(
              'How We Use Your Information',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: 10),
            Text(
              'We use the collected information for various purposes, including but not limited to:',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.black,
                fontSize: 14,
              ),
              textAlign: TextAlign.justify,
            ),
            SizedBox(height: 8),
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: text2.length,
              itemBuilder: (context, i) => Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    height: 5,
                    width: 5,
                    decoration: BoxDecoration(
                      color: Appcolor.black,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      text2[i],
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        color: Appcolor.black,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.justify,
                      softWrap: true,
                      overflow: TextOverflow.clip,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            Text(
              'Data Security',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: 10),
            Text(
              'We employ industry-standard security measures to protect your personal information from unauthorized access, disclosure, alteration, and destruction. However, please be aware that no method of transmission over the internet or electronic storage is 100% secure.',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.black,
                fontSize: 14,
              ),
              textAlign: TextAlign.justify,
            ),
            SizedBox(height: 30),
            Text(
              'Third-Party Disclosures',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: 10),
            Text(
              'We do not sell, trade, or otherwise transfer your personal information to third parties without your consent. However, we may share non-personal information with trusted third parties to assist us in website analytics and improving our services.',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.black,
                fontSize: 14,
              ),
              textAlign: TextAlign.justify,
            ),
            SizedBox(height: 30),
            Text(
              'Your Rights',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: 10),
            Text(
              'You have the right to access, correct, and delete your personal information. To exercise these rights or for any privacy-related concerns, please contact us at [contact email]. ',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.black,
                fontSize: 14,
              ),
              textAlign: TextAlign.justify,
            ),
            SizedBox(height: 30),
            Text(
              'Policy Changes',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: 10),
            Text(
              'This Privacy Policy may be updated periodically. The latest version will be posted on this page with the revised effective date.',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.black,
                fontSize: 14,
              ),
              textAlign: TextAlign.justify,
            ),
            SizedBox(height: 30),
            Text(
              'Contact Us',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: 10),
            Text(
              'If you have any questions or concerns regarding this Privacy Policy, please contact us at [contact email].',
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Appcolor.black,
                fontSize: 14,
              ),
              textAlign: TextAlign.justify,
            ),
            SizedBox(height: 30),
            Container(
              height: 62,
              color: Color(0xFFECEEFB),
              child: Center(
                child: Text(
                  'Thank you for trusting Us !',
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: Appcolor.mainLight,
                    fontWeight: FontWeight.w400,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
