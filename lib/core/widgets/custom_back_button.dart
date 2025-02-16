import 'package:cogninue/gen/colors.gen.dart';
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
    return Container(
      width: 32.w,
      height: 32.w,
      decoration: BoxDecoration(
        color: ColorName.containerQuanternary,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        padding: EdgeInsets.all(0),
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
          size: 16.sp,
        ),
      ),
    );
  }
}
