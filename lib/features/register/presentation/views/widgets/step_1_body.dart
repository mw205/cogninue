import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/register/presentation/views/step_2_view.dart';
import 'package:cogninue/features/register/presentation/views/widgets/shared_widget_in_steps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class Step1Body extends StatelessWidget {
  const Step1Body({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SharedWidgetInSteps(
            title: "What’s your name?",
            
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                CustomTextFormField(label: "First name"),
                Gap(8.h),
                CustomTextFormField(label: "Last name"),
                Gap(374.h),
                CustomButton(
                  boarderRadius: 21.r,
                  title: "Continue",
                  onTap: () {
                    Get.toNamed(Step2View.id);
                  },
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
