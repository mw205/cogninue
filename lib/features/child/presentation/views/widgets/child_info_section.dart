import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/utils/helpers/helpers.dart';
import 'package:cogninue/features/home/data/models/child_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ChildInfoSection extends StatelessWidget {
  const ChildInfoSection({super.key, required this.child});
  final ChildEntity child;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.only(
            right: 16.w,
            left: 16.w,
            top: 12.h,
            bottom: 16.h,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                child.name ?? '',
                style: AppTextStyles.kBlack24FontW600.copyWith(
                  fontFamily: Helpers.textIsArabic(text: child.name ?? '')
                      ? AppTextStyles.arabicFontFamily
                      : AppTextStyles.englishFontFamily,
                ),
              ),
              Text(
                "${child.age} ${"years".tr}",
                style: AppTextStyles.kTextTeretiary16FontW500,
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            right: 16.w,
            left: 16.w,
            top: 12.h,
            bottom: 16.h,
          ),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              "Ali, who is 5 years old at Mansoura Primary School, is good at science and loves apples"
                  .tr,
              style: AppTextStyles.kTextSecondary16FontW500,
            ),
          ),
        ),
      ],
    );
  }
}
