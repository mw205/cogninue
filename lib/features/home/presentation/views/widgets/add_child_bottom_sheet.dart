import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_back_button.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class AddChildBottomSheet extends StatelessWidget {
  const AddChildBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(12.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomBackButton(),
                Spacer(),
                Text(
                  "Add new child's",
                  style: AppTextStyles.kBlack16FontW500,
                ),
                Spacer()
              ],
            ),
            Gap(39.5.h),
            Assets.images.userFollow.svg(),
            Gap(26.h),
            Text("Add Child", style: AppTextStyles.kBlack28FontW600),
            Gap(52.5.h),
            CustomTextFormField(label: "Child Name"),
            Gap(20.h),
            CustomTextFormField(
              label: "Birth Date",
              keyboardType: TextInputType.datetime,
            ),
            Gap(20.h),
            CustomTextFormField(label: "User Name"),
            Gap(20.h),
            CustomTextFormField(
              label: "Password",
              obscureText: true,
            ),
            Gap(20.h),
            CustomTextFormField(
              label: "Coniform Password",
              obscureText: true,
            ),
            Gap(75.h),
            Padding(
              padding: const EdgeInsets.only(bottom: 37.0),
              child: CustomButton(
                borderRadius: 21.r,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child:
                      Text("Continue", style: AppTextStyles.kWhite16FontW500),
                ),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
