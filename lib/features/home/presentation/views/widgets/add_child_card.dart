import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddChildCard extends StatelessWidget {
  const AddChildCard({super.key, this.isChildAdded = false});
  final bool isChildAdded;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20.h),
      decoration: BoxDecoration(
        color: ColorName.primary95,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Assets.images.child.svg(),
              Text(
                "To begin your journey, add your first child and start connecting with them today!",
                style: AppTextStyles.kBlack16FontW600,
              )
            ],
          ),
          CustomButton(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.add_outlined,
                  color: Colors.white,
                  size: 18.sp,
                ),
                Text(
                  "Add your first child",
                  style: AppTextStyles.kWhite16FontW500,
                )
              ],
            ),
            onTap: () {},
          )
        ],
      ),
    );
  }
}
