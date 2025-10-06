import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:flutter/material.dart';

class ResetpassInput extends StatelessWidget {
  const ResetpassInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Password", style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 5),

        TextFormGen(
          hint: ' password',
          lable: '**********',
          typekey: TextInputType.name,
        ),
        const SizedBox(height: 20),
        Text("Confirm Password", style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 5),

        TextFormGen(
          hint: ' password',
          lable: '**********',
          typekey: TextInputType.name,
        ),

        const SizedBox(height: 30),
      ],
    );
  }
}
