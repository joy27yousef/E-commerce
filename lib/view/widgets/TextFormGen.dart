import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';

class TextFormGen extends StatelessWidget {
  final String hint;
  final String lable;
  final Icon? iconform;
  final TextInputType typekey;

  const TextFormGen({
    super.key,
    required this.hint,
    required this.lable,
    this.iconform,
    required this.typekey,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: typekey,
      cursorColor: Appcolor.mainLight,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: Theme.of(context).textTheme.bodyMedium!,
        focusColor: Appcolor.mainLight,

        suffixIcon: iconform != null
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: iconform,
              )
            : null,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: Appcolor.greyLight, width: 0.5),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Appcolor.greyLight, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: Appcolor.darkBlue, width: 1),
        ),
        label: Container(
          margin: const EdgeInsets.all(10),
          child: Text(
            lable,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Appcolor.greyLight,
            ),
          ),
        ),
      ),
    );
  }
}
