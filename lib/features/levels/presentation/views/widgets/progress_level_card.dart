import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class ProgressLevelCard extends StatelessWidget {
  final bool isLocked;

  const ProgressLevelCard({
    super.key,
    this.isLocked = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 150.h,
          width: 361.w,
          decoration: BoxDecoration(
            color: ColorName.surfaceContainerPrimary,
            borderRadius: BorderRadius.circular(24.r),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 32.r,
                      backgroundColor: isLocked
                          ? ColorName.containerTertiary
                          : ColorName.teal,
                      child: isLocked
                          ? Assets.images.lock.svg()
                          : Assets.images.star.svg(),
                    ),
                    Gap(12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Level 1",
                            style: AppTextStyles.kBlack24FontW600,
                          ),
                          Text(
                            "800 points to next level",
                            style: AppTextStyles.kTextTeretiary16FontW500,
                          ),
                          Gap(8.h),
                        ],
                      ),
                    ),
                  ],
                ),
                Gap(17.h),
                Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(50.r),
                      child: SizedBox(
                        height: 20.h,
                        width: 300.w,
                        child: LinearProgressIndicator(
                          value: 0.5,
                          backgroundColor: ColorName.white,
                          color: ColorName.primary,
                        ),
                      ),
                    ),
                    Gap(8.w),
                    Text(
                      "1/2",
                      style: AppTextStyles.kTextTeretiary16FontW600,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        Gap(16.h),
      ],
    );
  }
}
