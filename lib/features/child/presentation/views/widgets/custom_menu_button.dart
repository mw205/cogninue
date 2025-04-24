import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class CustomMenuButton extends StatelessWidget {
  const CustomMenuButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Container(
        decoration: BoxDecoration(
          color: ColorName.surfaceContainerQuanternary,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: PopupMenuButton(
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  child: Row(
                    children: [
                      Assets.images.qrcodeFill.svg(),
                      Gap(1.50.w),
                      Text(
                        "edit_child".tr,
                        style: AppTextStyles.kBlack14FontW500,
                      ),
                    ],
                  ),
                  onTap: () {
                    // Handle edit action
                  },
                ),
                PopupMenuItem(
                  child: Row(
                    children: [
                      Assets.images.deleteFill.svg(),
                      Gap(1.50.w),
                      Text(
                        "delete_child".tr,
                        style: AppTextStyles.kRed14FontW500,
                      ),
                    ],
                  ),
                  onTap: () {},
                ),
              ];
            },
            borderRadius: BorderRadius.circular(12.r),
            surfaceTintColor:
                ColorName.surfaceContainerSecondary,
          ),
        ),
      ),
    );
  }
}
