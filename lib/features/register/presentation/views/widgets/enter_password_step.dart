import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/register/presentation/views/widgets/custom_row.dart';
import 'package:cogninue/features/register/presentation/views/widgets/step_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class EnterPasswordStep extends StatelessWidget {
  const EnterPasswordStep({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          StepTitle(
            title: "Set your Password",
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomTextFormField(label: "Create password"),
                Gap(8.h),
                Text(
                  'Minimum requirement',
                  style: AppTextStyles.kBlack16FontW500,
                ),
                Gap(12.h),
                CustomRow(
                  title: 'Between 10 and 70 characters',
                ),
                Gap(10.h),
                CustomRow(
                  title: 'An uppercase character',
                ),
                Gap(10.h),
                CustomRow(
                  title: 'A lowercase character',
                ),
                Gap(10.h),
                CustomRow(
                  title: 'A number',
                ),
                Gap(10.h),
                CustomRow(
                  title: 'A special character',
                ),
                Gap(10.h),
                CustomRow(
                  title: 'Must not be the same as your previous passwords',
                ),
                Gap(231.h),
                CustomButton(
                  boarderRadius: 21.r,
                  title: "Continue",
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
