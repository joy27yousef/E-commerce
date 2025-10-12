import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';

class PriceRangeStyled extends StatelessWidget {
  const PriceRangeStyled({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(
          child: _PriceField(label: "Min", value: "300"),
        ),
        SizedBox(width: 20),
        Expanded(
          child: _PriceField(label: "Max", value: "800"),
        ),
      ],
    );
  }
}

class _PriceField extends StatelessWidget {
  final String label;
  final String value;

  const _PriceField({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      enabled: false, // غير تفاعلي
      initialValue: value,
      style: Theme.of(
        context,
      ).textTheme.headlineMedium!.copyWith(color: Appcolor.black),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: Theme.of(
          context,
        ).textTheme.bodySmall!.copyWith(color: Appcolor.shadeBlue),
        disabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(6),
        ),
        suffixIcon: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(
              Icons.arrow_drop_up_rounded,
              color: Appcolor.greyLight,
              size: 30,
            ),
            Icon(
              Icons.arrow_drop_down_rounded,
              color: Appcolor.greyLight,
              size: 30,
            ),
          ],
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      ),
    );
  }
}
