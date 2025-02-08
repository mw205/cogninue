import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class PasswordRequirement extends StatelessWidget {
  const PasswordRequirement({
    super.key,
    required this.title,
    required this.isSatisfied,
  });
  final String title;
  final bool isSatisfied;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        isSatisfied
            ? Assets.images.checkCircleFill.svg()
            : Assets.images.checkCircle.svg(),
        Gap(6.w),
        Text(
          title,
          style: AppTextStyles.kTeretiaryColor14FontW400,
        )
      ],
    );
  }
}
