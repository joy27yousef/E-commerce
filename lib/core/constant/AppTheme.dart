import 'package:e_commerce/core/constant/AppColor.dart';
import 'package:e_commerce/core/constant/AppFont.dart';
import 'package:flutter/material.dart';

ThemeData englishTheme = ThemeData(
  scaffoldBackgroundColor: Appcolor.background,
  appBarTheme: AppBarTheme(
    backgroundColor: Appcolor.darkBlue,
    elevation: 0,
    scrolledUnderElevation: 0,

    toolbarHeight: 85,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),
  ),
  textTheme: TextTheme(
    titleLarge: TextStyle(
      fontFamily: AppFonts.inter,
      color: Appcolor.darkBlue,
      fontSize: 28,
      fontWeight: FontWeight.w600,
    ),
    headlineMedium: TextStyle(
      fontFamily: AppFonts.inter,
      color: Appcolor.mainLight,
      fontSize: 18,
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: TextStyle(
      fontFamily: AppFonts.inter,
      color: Appcolor.darkBlue,
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
    bodySmall: TextStyle(
      fontFamily: AppFonts.inter,
      color: Appcolor.darkGray,
      fontSize: 15,
      fontWeight: FontWeight.w400,
    ),
    displaySmall: TextStyle(
      fontFamily: AppFonts.inter,
      color: Appcolor.darkBlue,
      fontSize: 22,
      fontWeight: FontWeight.w400,
    ),
    labelLarge: TextStyle(
      fontFamily: AppFonts.inter,
      color: Appcolor.darkGray,
      fontSize: 12,
      fontWeight: FontWeight.w400,
    ),
  ),
  // colorScheme: ColorScheme.light(
  //   onBackground: Colors.grey.shade400,
  //   primary: Appcolor.base,
  //   secondary: Colors.black,
  //   background: Colors.grey.shade100,
  // ),
);

ThemeData arabicTheme = ThemeData(
  scaffoldBackgroundColor: Appcolor.background,
  appBarTheme: AppBarTheme(
    scrolledUnderElevation: 0,
    titleTextStyle: TextStyle(
      color: Appcolor.black,
      fontSize: 18,
      fontFamily: AppFonts.inter,
      fontWeight: FontWeight.w600,
    ),
    backgroundColor: Appcolor.background,
    elevation: 0,
  ),
  textTheme: TextTheme(
    titleLarge: TextStyle(
      fontFamily: AppFonts.inter,
      color: Appcolor.darkBlue,
      fontSize: 28,
      fontWeight: FontWeight.w600,
    ),
    headlineMedium: TextStyle(
      fontFamily: AppFonts.inter,
      color: Appcolor.mainLight,
      fontSize: 18,
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: TextStyle(
      fontFamily: AppFonts.inter,
      color: Appcolor.darkBlue,
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
  ),
  // colorScheme: ColorScheme.light(
  //   onBackground: Colors.grey.shade400,
  //   primary: Appcolor.base,
  //   secondary: Colors.black,
  //   background: Colors.grey.shade100,
  // ),
);
