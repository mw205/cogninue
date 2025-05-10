import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_back_button.dart';
import 'package:cogninue/core/widgets/custom_stepper.dart';
import 'package:cogninue/features/child/presentation/view_model/add_child_cubit/add_child_step_cubit.dart';
import 'package:cogninue/features/child/presentation/views/widgets/add_child_photo_button.dart';
import 'package:cogninue/features/child/presentation/views/widgets/enter_child_age_step.dart';
import 'package:cogninue/features/child/presentation/views/widgets/enter_child_gender_step.dart';
import 'package:cogninue/features/child/presentation/views/widgets/enter_child_name.dart';
import 'package:cogninue/features/child/presentation/views/widgets/enter_password_and_username_step.dart';
import 'package:cogninue/features/child/presentation/views/widgets/enter_serial_number_step.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class AddChlidStepsView extends StatefulWidget {
  const AddChlidStepsView({
    super.key,
  });

  @override
  State<AddChlidStepsView> createState() => _AddChlidStepsViewState();
}

class _AddChlidStepsViewState extends State<AddChlidStepsView> {
  late AddChildStepCubit addChildStepCubit;
  DateTime? selectedDate;

  @override
  void initState() {
    addChildStepCubit = BlocProvider.of<AddChildStepCubit>(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // appbar
          Padding(
            padding: EdgeInsetsDirectional.only(start: 16.w, bottom: 24.h),
            child: Row(
              children: [
                CustomBackButton(
                  onPressed: () {
                    if (addChildStepCubit.steps > 1) {
                      addChildStepCubit.decreaseStep();
                    } else {
                      Get.back();
                    }
                  },
                ),
                Spacer(),
                Text(
                  "add_new_child".tr,
                  style: AppTextStyles.kBlack18FontW500,
                ),
                Spacer(),
              ],
            ),
          ),
          BlocBuilder<AddChildStepCubit, AddChildStepState>(
            builder: (context, state) {
              return Column(
                children: [
                  CustomStepper(
                    activeSteps: state is StepChanged
                        ? state.activeStep
                        : addChildStepCubit.steps,
                    steps: 5,
                  ),
                  Gap(16.h),
                  // add photo button
                  AddChildPhotoButton(
                    onAddPhotoTap: () {
                      return addChildStepCubit.pickImage();
                    },
                  ),
                ],
              );
            },
          ),

          Gap(32.h),
          // page view of steps (name , user name and password, serial number , gender, age)
          Expanded(
            child: PageView(
              controller: addChildStepCubit.pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                EnterChildNameStep().animate().fadeIn(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeIn,
                    ),
                EnterPasswordAndPasswordStep().animate().fadeIn(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeIn,
                    ),
                EnterSerialNumberStep().animate().fadeIn(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeIn,
                    ),
                EnterChildGenderStep().animate().fadeIn(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeIn,
                    ),
                EnterChildAgeStep().animate().fadeIn(
                      duration: Duration(milliseconds: 500),
                      curve: Curves.easeIn,
                    ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
