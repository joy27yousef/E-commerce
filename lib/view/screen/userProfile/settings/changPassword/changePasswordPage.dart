import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:e_commerce/view/widgets/appBartitle.dart';
import 'package:e_commerce/view/widgets/boxText.dart';
import 'package:flutter/material.dart';

class ChangePasswordPage extends StatelessWidget {
  const ChangePasswordPage({super.key});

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
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  SizedBox(height: 20),

                  Text(
                    'Old Password ',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
                  ),
                  SizedBox(height: 10),
                  TextFormGen(
                    hint: 'Password',
                    lable: '****************',
                    typekey: TextInputType.text,
                  ),
                  SizedBox(height: 20),
                  Text(
                    'New Password ',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
                  ),
                  SizedBox(height: 10),
                  TextFormGen(
                    hint: 'Password',
                    lable: '****************',
                    typekey: TextInputType.text,
                  ),
                  SizedBox(height: 20),
                  Text(
                    'Confirm Password',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium!.copyWith(color: Appcolor.mainLight),
                  ),
                  SizedBox(height: 10),
                  TextFormGen(
                    hint: 'Password ',
                    lable: '****************',
                    typekey: TextInputType.text,
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),

            const SizedBox(height: 20),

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
}
