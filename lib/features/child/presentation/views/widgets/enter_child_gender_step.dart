import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/features/child/presentation/view_model/add_child_cubit/add_child_step_cubit.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../../../core/widgets/custom_button.dart';

class EnterChildGenderStep extends StatefulWidget {
  const EnterChildGenderStep({super.key});

  @override
  State<EnterChildGenderStep> createState() => _EnterChildGenderStepState();
}

enum Gender { male, female }

class _EnterChildGenderStepState extends State<EnterChildGenderStep> {
  Gender? selectedGender;
  late AddChildStepCubit addChildStepsCubit;
  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    addChildStepsCubit = BlocProvider.of<AddChildStepCubit>(context);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
            onTap: isButtonEnabled
                ? () {
                    addChildStepsCubit.increaseStep();
                  }
                : null,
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
