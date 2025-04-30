import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class LevelCard extends StatelessWidget {
  final bool isLocked;

  const LevelCard({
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
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 14.0, vertical: 14.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(r"2$",
                        style: (AppTextStyles.kTextTeretiary16FontW600)),
                  ],
                ),
              ),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: CircleAvatar(
                      radius: 32.r,
                      backgroundColor: isLocked
                          ? ColorName.containerTertiary
                          : ColorName.teal,
                      child: isLocked
                          ? Assets.images.lock.svg()
                          : Assets.images.star.svg(),
                    ),
                  ),
                  Gap(12.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Leve 1",
                        style: (AppTextStyles.kBlack24FontW600),
                      ),
                      Text(
                        "800 points to next level",
                        style: (AppTextStyles.kTextTeretiary16FontW500),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
        Gap(16.h),
      ],
    );
  }
}
