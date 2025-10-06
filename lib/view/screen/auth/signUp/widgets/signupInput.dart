import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:flutter/material.dart';

class Signupinput extends StatelessWidget {
  const Signupinput({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        // Email
        Text("Email", style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 5),

        TextFormGen(
          hint: 'email',
          lable: 'example',
          typekey: TextInputType.emailAddress,
        ),
        const SizedBox(height: 20),
        // name
        Text("Full Name", style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 5),

        TextFormGen(
          hint: ' Name',
          lable: 'Your Name',
          typekey: TextInputType.name,
        ),
        const SizedBox(height: 20),
        // password
        Text("Password", style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 5),

        TextFormGen(
          hint: ' password',
          lable: '**********',
          typekey: TextInputType.name,
        ),
        const SizedBox(height: 20),
        // Confirm Password
        Text("Confirm Password", style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 5),
        TextFormGen(
          hint: ' password',
          lable: '**********',
          typekey: TextInputType.name,
        ),
        const SizedBox(height: 50),
      ],
    );
  }
}
