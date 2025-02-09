import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'add_child_bottom_sheet.dart';

class AddChildCard extends StatelessWidget {
  const AddChildCard({super.key, this.isChildAdded = false});
  final bool isChildAdded;

  void showAddChildBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) => const AddChildBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(16.w),
      padding: EdgeInsets.all(20.h),
      decoration: BoxDecoration(
        color: ColorName.primary95,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Assets.images.child.svg(width: 52.w),
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.only(start: 8.w),
                  child: Text(
                    "To begin your journey, add your first child and start connecting with them today!",
                    style: AppTextStyles.kBlack16FontW600,
                    textAlign: TextAlign.start,
                  ),
                ),
              )
            ],
          ),
          Gap(16.h),
          CustomButton(
            borderRadius: 21.r,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 14.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_outlined, color: Colors.white, size: 18.sp),
                  SizedBox(width: 8.w),
                  Text("Add your first child",
                      style: AppTextStyles.kWhite16FontW500),
                ],
              ),
            ),
            onTap: () {
              showAddChildBottomSheet(context);
            },
          )
        ],
      ),
    );
  }
}
