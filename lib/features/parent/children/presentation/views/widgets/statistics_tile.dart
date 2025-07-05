import 'package:cogninue/core/utils/app_utils.dart';
import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StatisticsTile extends StatelessWidget {
  const StatisticsTile({super.key, required this.label, required this.amount});
  final String label;
  final String amount;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppScreenUtils.w * 0.4,
      padding: EdgeInsetsDirectional.only(
        start: 4.w,
        end: 12.w,
        top: 16.h,
        bottom: 16.h,
      ),
      decoration: BoxDecoration(
        color: ColorName.mintCream,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.kDarkGrey14FontW500,
          ),
          Text(
            amount,
            style: AppTextStyles.kDarkGrey14FontW500,
          )
        ],
      ),
    );
  }
}
