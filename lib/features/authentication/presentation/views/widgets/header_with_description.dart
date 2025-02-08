import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/icon_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class HeaderWithDescription extends StatelessWidget {
  const HeaderWithDescription({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });
  final Widget icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconAvatar(
              child: icon,
            ),
          ],
        ),
        Gap(16.h),
        Text(
          title,
          style: AppTextStyles.kBlack28FontW600,
        ),
        Text(
          description,
          style: AppTextStyles.kTextTeretiary16FontW400,
        ),
      ],
    );
  }
}
