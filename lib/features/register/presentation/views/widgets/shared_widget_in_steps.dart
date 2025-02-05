import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_back_button.dart';
import 'package:cogninue/features/register/presentation/views/widgets/custom_circle_avatar.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class SharedWidgetInSteps extends StatelessWidget {
  const SharedWidgetInSteps({
    super.key,
    required this.title,
  });
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 54.h,
        ),
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CustomBackButton(),
            ),
          ],
        ),
        Gap(24.h),
        CustomCircleAvatar(child: Assets.images.userFollow.svg()),
        Gap(16.h),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            title,
            style: AppTextStyles.kBlack28FontW600,
          ),
        ),
        Gap(24.h)
      ],
    );
  }
}
