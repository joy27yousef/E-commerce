import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:flutter/material.dart';

class ContactUsInput extends StatelessWidget {
  const ContactUsInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Contact Us',
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            fontSize: 18,
            color: Appcolor.mainLight,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Get in Touch with us, and let us know how we can help you',
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
            fontSize: 14,
            color: Appcolor.black,
            fontWeight: FontWeight.w400,
          ),
        ),
        SizedBox(height: 35),

        Text(
          'Full Name',
          style: Theme.of(
            context,
          ).textTheme.labelLarge!.copyWith(color: Appcolor.black),
        ),
        SizedBox(height: 10),
        TextFormGen(
          hint: '',
          lable: 'ex: Jone Williams',
          typekey: TextInputType.text,
        ),
        SizedBox(height: 20),
        Text(
          'Email Address',
          style: Theme.of(
            context,
          ).textTheme.labelLarge!.copyWith(color: Appcolor.black),
        ),
        SizedBox(height: 10),
        TextFormGen(
          hint: '',
          lable: 'ex: mail@domain.com',
          typekey: TextInputType.text,
        ),
        SizedBox(height: 20),
        Text(
          'Message',
          style: Theme.of(
            context,
          ).textTheme.labelLarge!.copyWith(color: Appcolor.black),
        ),
        SizedBox(height: 10),
        TextFormGen(
          hint: '',
          lable: 'Your Message Here ...',
          typekey: TextInputType.text,
          isMessage: true,
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(),
            InkWell(
              child: Container(
                height: 46,
                width: 140,
                decoration: BoxDecoration(
                  color: Appcolor.secondary,
                  borderRadius: BorderRadius.all(Radius.circular(6)),
                ),
                child: Center(
                  child: Text(
                    'Submit',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.copyWith(color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 50),
      ],
    );
  }
}
