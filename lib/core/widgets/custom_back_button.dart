import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CustomBackButton extends StatelessWidget {
  const CustomBackButton(
      {super.key, this.iconColor = Colors.black, this.onPressed});
  final Color iconColor;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed ??
          () {
            //check first if the context can pop or not
            if (Navigator.of(context).canPop()) {
              Get.back();
            }
          },
      icon: Icon(
        Icons.arrow_back_ios_rounded,
        color: iconColor,
        size: 24.sp,
      ),
    );
  }
}
