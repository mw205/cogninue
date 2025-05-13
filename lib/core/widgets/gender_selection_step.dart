import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/step_title.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../core/widgets/custom_button.dart';
import '../models/gender_enum.dart';

class GenderSelectionStep extends StatefulWidget {
  const GenderSelectionStep(
      {super.key,
      required this.onContinue,
      required this.onGenderSelected,
      this.title});
  final VoidCallback onContinue;
  final void Function(Gender gender) onGenderSelected;

  final String? title;
  @override
  State<GenderSelectionStep> createState() => _GenderSelectionStepState();
}

class _GenderSelectionStepState extends State<GenderSelectionStep> {
  Gender? selectedGender;
  bool isButtonEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        widget.title == null ? SizedBox() : StepTitle(title: widget.title!),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            children: [
              genderButton(Gender.male, "male".tr, Icons.male),
              Gap(16.h),
              genderButton(Gender.female, "female".tr, Icons.female),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: CustomButton(
            enabeled: isButtonEnabled,
            borderRadius: 21.r,
            title: "continue".tr,
            color: isButtonEnabled ? ColorName.primary : ColorName.neutral80,
            onTap: isButtonEnabled ? widget.onContinue : null,
          ),
        )
      ],
    );
  }

  Widget genderButton(Gender gender, String text, IconData icon) {
    bool isSelected = selectedGender == gender;
    return CustomButton(
      onTap: () {
        setState(() {
          selectedGender = gender;
          isButtonEnabled = true;
        });

        widget.onGenderSelected(gender);
      },
      title: text,
      borderRadius: 20.r,
      color: Colors.transparent,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color:
              isSelected ? ColorName.primary : ColorName.containerQuanternary,
          borderRadius: BorderRadius.circular(20.r),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.5.h),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.black,
            ),
            Gap(10.w),
            Text(
              text,
              style: isSelected
                  ? AppTextStyles.kWhite18FontW500.copyWith(
                      fontFamily: AppTextStyles.getFontFamily(),
                    )
                  : AppTextStyles.kBlack18FontW500.copyWith(
                      fontFamily: AppTextStyles.getFontFamily(),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
