import 'package:e_commerce/view/widgets/TextFormGen.dart';
import 'package:flutter/material.dart';

class Verifyinput extends StatelessWidget {
  const Verifyinput({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Enter Your Code", style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 5),

        TextFormGen(hint: ' code', lable: '*****', typekey: TextInputType.name),
        const SizedBox(height: 20),
      ],
    );
  }
}
