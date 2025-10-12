import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';

class DropdownGen extends StatelessWidget {
  final String hint;
  final List<String> items;
  final Icon? iconform;
  final String? selectedValue;
  final Color? color;
  final void Function(String?) onChanged;

  const DropdownGen({
    super.key,

    required this.hint,
    required this.items,
    this.iconform,
    this.selectedValue,
    required this.onChanged,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: selectedValue,
      onChanged: onChanged,
      hint: Text(
        hint,
        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
          fontWeight: FontWeight.w400,
          color: color ?? Appcolor.greyLight,
        ),
      ),
      icon: Icon(
        Icons.keyboard_arrow_down_rounded,
        color: color ?? Appcolor.greyLight,
        size: 24,
      ),
      decoration: InputDecoration(
        // احذف hintText و hintStyle من هون 👇
        suffixIcon: iconform != null
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: iconform,
              )
            : null,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(
            color: color ?? Appcolor.greyLight,
            width: 0.5,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: color ?? Appcolor.greyLight, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: Appcolor.darkBlue, width: 1),
        ),
      ),
      dropdownColor: Colors.white,
      items: items
          .map(
            (item) => DropdownMenuItem<String>(
              value: item,
              child: Text(
                item,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
