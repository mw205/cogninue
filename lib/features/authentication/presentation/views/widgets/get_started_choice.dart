import 'package:cogninue/core/utils/app_utils.dart';
import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RoleOption extends StatelessWidget {
  const RoleOption({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.onTap,
    required this.isEnabled,
  });
  final String title;
  final String subtitle;
  final Widget image;
  final void Function()? onTap;
  final bool isEnabled;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 200),
      curve: Curves.easeIn,
      padding: EdgeInsets.symmetric(vertical: 8.h),
      width: AppScreenUtils.w,
      decoration: BoxDecoration(
        color: isEnabled ? ColorName.primary95 : ColorName.containerQuanternary,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: isEnabled ? ColorName.primary : Colors.transparent,
        ),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            image,
          ],
        ),
        title: Text(
          title,
          style: AppTextStyles.kBlack20FontW600,
        ),
        subtitle: Text(
          subtitle,
          style: AppTextStyles.kTeretiaryColor14FontW400,
        ),
      ),
    );
  }
}
