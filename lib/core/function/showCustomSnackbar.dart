import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';

void showCustomSnackbar({
  required BuildContext context,
  required String title,
  required String message,
  IconData? icon,
  Color? backgroundColor,
  Color? textColor,
  Duration duration = const Duration(seconds: 3),
}) {
  final snackBar = SnackBar(
    elevation: 10,
    duration: duration,
    backgroundColor: backgroundColor ?? Appcolor.mainLight,
    content: Row(
      children: [
        if (icon != null) Icon(icon, color: textColor ?? Colors.white),
        if (icon != null) const SizedBox(width: 10),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: textColor ?? Colors.white,
                ),
              ),
              const SizedBox(height: 2),
              Text(message, style: TextStyle(color: textColor ?? Colors.white)),
            ],
          ),
        ),
      ],
    ),
    behavior: SnackBarBehavior.floating,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
    margin: const EdgeInsets.all(15),
  );

  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}
