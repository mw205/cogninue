import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class CustomRow extends StatelessWidget {
  const CustomRow({
    super.key,
    required this.title,
  });
  final String title;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Assets.images.checkCircle.svg(),
        Gap(6.w),
        Text(
          title,
          style: AppTextStyles.kTeretiaryColor14FontW400,
        )
      ],
    );
  }
}
