import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/icon_avatar.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class StepTitle extends StatelessWidget {
  const StepTitle({
    super.key,
    required this.title,
  });
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Gap(16.h),
          Row(
            children: [
              IconAvatar(child: Assets.images.userFollow.svg()),
            ],
          ),
          Gap(16.h),
          Text(
            title,
            style: AppTextStyles.kBlack28FontW600,
          ),
          Gap(24.h)
        ],
      ),
    );
  }
}
