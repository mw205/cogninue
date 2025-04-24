import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_back_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, this.actions, this.title});
  final List<Widget>? actions;
  final String? title;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(52.h),
        Row(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: CustomBackButton(),
            ),
            Spacer(),
            title != null
                ? Text(
                    title!,
                    style: AppTextStyles.kBlack16FontW600,
                  )
                : SizedBox.shrink(),
            Spacer(),
            ...actions ??
                [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: SizedBox(),
                  )
                ],
          ],
        ),
      ],
    );
  }
}
