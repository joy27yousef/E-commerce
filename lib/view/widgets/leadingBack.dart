import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LeadingBack extends StatelessWidget {
  final Color color;
  const LeadingBack({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.all(Radius.circular(15)),
      child: Icon(Icons.arrow_back_ios_new_rounded, color: color),
      onTap: () => Get.back(),
    );
  }
}
