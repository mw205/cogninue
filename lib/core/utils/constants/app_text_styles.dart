import 'package:cogninue/gen/colors.gen.dart';
import 'package:cogninue/gen/fonts.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AppTextStyles {
  AppTextStyles._();

  /// Returns the font family based on the current locale.
  ///
  /// If the current locale is Arabic, returns [FontFamily.rubik].
  /// Otherwise, returns [FontFamily.sFProRounded].
  static String getFontFamily() {
    return Get.locale!.languageCode == 'ar'
        ? FontFamily.sFArabicRounded
        : FontFamily.sFProRounded;
  }

  static String get arabicFontFamily => FontFamily.sFArabicRounded;
  static String get englishFontFamily => FontFamily.sFProRounded;

  // White Text Styles
  static TextStyle kWhite15FontW700 = TextStyle(
    color: Colors.white,
    fontSize: 15.sp,
    fontWeight: FontWeight.w700,
    fontFamily: getFontFamily(),
  );
  static TextStyle kWhite10FontW700 = TextStyle(
    color: Colors.white,
    fontSize: 10.sp,
    fontWeight: FontWeight.w700,
    fontFamily: getFontFamily(),
  );
  static TextStyle kWhite16FontW500 = TextStyle(
    color: ColorName.white,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );
  static TextStyle kWhite18FontW500 = TextStyle(
    color: ColorName.white,
    fontSize: 18.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );

  // Black Text Styles
  static TextStyle kBlack11FontW400 = TextStyle(
    color: Colors.black,
    fontSize: 11.sp,
    fontWeight: FontWeight.w400,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack10FontW200 = TextStyle(
    color: Colors.black,
    fontSize: 10.sp,
    fontWeight: FontWeight.w200,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack13FontW400 = TextStyle(
    color: Colors.black,
    fontSize: 13.sp,
    fontWeight: FontWeight.w400,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack14FontW500 = TextStyle(
    color: Colors.black,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack14FontW600 = TextStyle(
    color: Colors.black,
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack32FontW700 = TextStyle(
    color: Colors.black,
    fontSize: 32.sp,
    fontWeight: FontWeight.w700,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack11FontW700 = TextStyle(
    color: Colors.black,
    fontSize: 32.sp,
    fontWeight: FontWeight.w700,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack32FontW600 = TextStyle(
    color: Colors.black,
    fontSize: 32.sp,
    fontWeight: FontWeight.w600,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack15FontW700 = TextStyle(
    color: Colors.black,
    fontSize: 15.sp,
    fontWeight: FontWeight.w700,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack16FontW500 = TextStyle(
    color: Colors.black,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack16FontW400 = TextStyle(
    color: Colors.black,
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack18FontW500 = TextStyle(
    color: Colors.black,
    fontSize: 18.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack16FontW600 = TextStyle(
    color: Colors.black,
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack15FontW600 = TextStyle(
    color: Colors.black,
    fontSize: 15.sp,
    fontWeight: FontWeight.w600,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack20FontW600 = TextStyle(
    color: Colors.black,
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack20FontW200 = TextStyle(
    color: Colors.black,
    fontSize: 20.sp,
    fontWeight: FontWeight.w200,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack22FontW600 = TextStyle(
    color: Colors.black,
    fontSize: 22.sp,
    fontWeight: FontWeight.w600,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack24FontW600 = TextStyle(
    color: Colors.black,
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
    fontFamily: getFontFamily(),
  );
  static TextStyle kBlack28FontW600 = TextStyle(
    color: Colors.black,
    fontSize: 28.sp,
    fontWeight: FontWeight.w600,
    fontFamily: getFontFamily(),
  );

  // Tertiary Text Styles
  static TextStyle kTextTeretiary12FontW500 = TextStyle(
    color: ColorName.textTeretiary,
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );
  static TextStyle kTeretiaryColor14FontW400 = TextStyle(
    color: ColorName.textTeretiary,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    fontFamily: getFontFamily(),
  );
  static TextStyle kTeretiaryColor14FontW500 = TextStyle(
    color: ColorName.textTeretiary,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );
  static TextStyle kTextTeretiary16FontW500 = TextStyle(
    color: ColorName.textTeretiary,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );
  static TextStyle kTextTeretiary16FontW600 = TextStyle(
    color: ColorName.textTeretiary,
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    fontFamily: getFontFamily(),
  );
  static TextStyle kTextTeretiary16FontW400 = TextStyle(
    color: ColorName.textTeretiary,
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    fontFamily: getFontFamily(),
  );
  static TextStyle kTextTeretiary12FontW400 = TextStyle(
    color: ColorName.textTeretiary,
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    fontFamily: getFontFamily(),
  );

  // Neutral Colors
  static TextStyle kNeutrual6016FontW500 = TextStyle(
    color: ColorName.neutral60,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );

  // Error Text Style
  static TextStyle kRed12FontW400 = TextStyle(
    color: ColorName.error,
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    fontFamily: getFontFamily(),
  );
  static TextStyle kRed14FontW400 = TextStyle(
    color: ColorName.error,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    fontFamily: getFontFamily(),
  );
  static TextStyle kRed14FontW500 = TextStyle(
    color: ColorName.error,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );
  static TextStyle kRed16FontW600 = TextStyle(
    color: ColorName.error,
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
    fontFamily: getFontFamily(),
  );

  // Primary Text Styles
  static TextStyle kPrimary11FontW400 = TextStyle(
    color: ColorName.primary,
    fontSize: 11.sp,
    fontWeight: FontWeight.w400,
    fontFamily: getFontFamily(),
  );
  static TextStyle kPrimary14FontW500 = TextStyle(
    color: ColorName.primary,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );
  static TextStyle kPrimary12FontW500 = TextStyle(
    color: ColorName.primary,
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );
  static TextStyle kPrimary16FontW500 = TextStyle(
    color: ColorName.primary,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );
  static TextStyle kPrimary18FontW500 = TextStyle(
    color: ColorName.primary,
    fontSize: 18.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );
  static TextStyle kPrimary44FontW500 = TextStyle(
    color: ColorName.primary,
    fontSize: 44.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );
  static TextStyle kPrimary64FontW500 = TextStyle(
    color: ColorName.primary,
    fontSize: 64.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );
  //text secondary colors
  static TextStyle kTextSecondary16FontW500 = TextStyle(
    color: ColorName.textSecondary,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );
  static TextStyle kDarkGrey14FontW500 = TextStyle(
    color: ColorName.darkGrey,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );
  static TextStyle kDarkGrey12FontW500 = TextStyle(
    color: ColorName.darkGrey,
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    fontFamily: getFontFamily(),
  );
}
