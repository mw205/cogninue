import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChildInfoListTile extends StatelessWidget {
  const ChildInfoListTile(
      {super.key, required this.title, required this.value, this.valueColor});
  final String title;
  final String value;
  final Color? valueColor;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ColorName.surfaceContainerPrimary,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: ListTile(
        title: Text(
          title,
          style: AppTextStyles.kBlack20FontW600,
        ),
        trailing: Text(
          value,
          style: AppTextStyles.kTextTeretiary16FontW500
              .copyWith(color: valueColor),
        ),
      ),
    );
  }
}
