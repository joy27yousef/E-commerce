import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:flutter/material.dart';

class ForgetpassInput extends StatelessWidget {
  const ForgetpassInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Email
        Text("Email", style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 5),

        TextFormGen(
          hint: 'email',
          lable: 'example',
          typekey: TextInputType.emailAddress,
        ),
        const SizedBox(height: 30),
      ],
    );
  }
}
