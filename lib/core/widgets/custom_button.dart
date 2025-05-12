import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../gen/colors.gen.dart';

class CustomButton extends StatelessWidget {
  const CustomButton(
      {super.key,
      required this.onTap,
      this.title,
      this.color = ColorName.primary,
      this.width,
      this.height,
      this.image,
      this.enabeled = true,
      this.isCircle = false,
      this.borderRadius,
      this.child,
      this.radius,
      this.titleTextStyle,
      this.isLoading = false});
  final void Function()? onTap;
  final String? title;
  final Color color;
  final String? image;
  final double? width;
  final double? height;
  final double? radius;
  final double? borderRadius;
  final bool enabeled;
  final bool isCircle;
  final Widget? child;
  final TextStyle? titleTextStyle;
  final bool isLoading;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
          color: enabeled ? color : ColorName.neutral80,
          borderRadius: BorderRadius.circular(borderRadius ?? 21.r),
          image: image == null
              ? null
              : DecorationImage(
                  image: AssetImage(image!),
                  fit: BoxFit.cover,
                ),
        ),
        height: radius ?? height,
        width: radius ?? width,
        child: isLoading
            ? Padding(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                child: Center(
                  child: CircularProgressIndicator(
                    color: Colors.white,
                  ),
                ),
              )
            : child ??
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 18.5.h),
                  child: Text(
                    title ?? "",
                    style: titleTextStyle ??
                        (enabeled
                            ? AppTextStyles.kWhite16FontW500.copyWith(
                                fontFamily: AppTextStyles.getFontFamily(),
                              )
                            : AppTextStyles.kNeutrual6016FontW500.copyWith(
                                fontFamily: AppTextStyles.getFontFamily(),
                              )),
                  ),
                ),
      ),
    );
  }
}
