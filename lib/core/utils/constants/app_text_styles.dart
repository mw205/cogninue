import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextStyles {
  static TextStyle kWhite15FontW700 = TextStyle(
    color: Colors.white,
    fontSize: 15.sp,
    fontWeight: FontWeight.w700,
  );

  static TextStyle kBlack15FontW700 = TextStyle(
    color: Colors.black,
    fontSize: 15.sp,
    fontWeight: FontWeight.w700,
  );
  static TextStyle kBlack16FontW500 = TextStyle(
    color: Colors.black,
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
  );

  static TextStyle kBlack11FontW400 = TextStyle(
    color: Colors.black,
    fontSize: 11.sp,
    fontWeight: FontWeight.w400,
  );
  static TextStyle kBlack24FontW600 = TextStyle(
    color: Colors.black,
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
  );
  static TextStyle kRed11FontW400 = TextStyle(
    color: ColorName.error,
    fontSize: 11.sp,
    fontWeight: FontWeight.w400,
  );
  static TextStyle kGrey11WithOpacity50FontW400 = TextStyle(
    color: Colors.grey.withValues(alpha: 0.5),
    fontSize: 11.sp,
    fontWeight: FontWeight.w400,
  );
}
