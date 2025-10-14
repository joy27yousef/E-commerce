import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:flutter/material.dart';

class TextFormGen extends StatelessWidget {
  final String hint;
  final String lable;
  final Icon? iconform;
  final bool? fillcolor;
  final TextInputType typekey;
  final bool isMessage;
  final TextEditingController? mycontroller;
  final String? Function(String?)? valid;
  final bool? obscureText;
  final void Function()? onTapicon;

  const TextFormGen({
    super.key,
    required this.hint,
    required this.lable,
    this.iconform,
    this.fillcolor,
    required this.typekey,
    this.isMessage = false,
    this.mycontroller,
    this.valid,
    this.obscureText,
    this.onTapicon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: obscureText == null || obscureText == false ? false : true,
      validator: valid,
      controller: mycontroller,
      keyboardType: typekey,
      cursorColor: Appcolor.mainLight,
      minLines: isMessage ? 6 : 1,
      maxLines: isMessage ? 10 : 1,
      decoration: InputDecoration(
        filled: true,
        fillColor: fillcolor == null
            ? Appcolor.background
            : Colors.grey.shade100,

        // 👇 هذا هو التغيير الأساسي
        hintText: lable, // الليبل نفسه يصير hint داخل الحقل
        hintStyle: TextStyle(
          color: Appcolor.greyLight,
          fontSize: 16,
          fontWeight: FontWeight.w400,
        ),

        focusColor: Appcolor.mainLight,

        suffixIcon: iconform != null
            ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: onTapicon,
                  child: iconform,
                ),
              )
            : null,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(
            color: fillcolor == null ? Appcolor.greyLight : Appcolor.background,
            width: 0.5,
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Appcolor.greyLight, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: BorderSide(color: Appcolor.darkBlue, width: 1),
        ),
      ),
    );
  }
}
