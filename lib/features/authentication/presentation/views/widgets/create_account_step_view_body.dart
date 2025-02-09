import 'package:cogninue/core/widgets/custom_back_button.dart';
import 'package:cogninue/features/authentication/presentation/view_models/create_account_steps_cubit/create_account_steps_cubit.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/add_photo_step.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/custom_stepper.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/enter_name_step.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/enter_age_step.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/enter_password_step.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/gender_selection_step.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class CreateAccountStepViewBody extends StatefulWidget {
  const CreateAccountStepViewBody({
    super.key,
  });

  @override
  State<CreateAccountStepViewBody> createState() =>
      _CreateAccountStepViewBodyState();
}

class _CreateAccountStepViewBodyState extends State<CreateAccountStepViewBody> {
  late CreateAccountStepsCubit createAccountStepsCubit;

  @override
  void initState() {
    super.initState();
    createAccountStepsCubit = BlocProvider.of<CreateAccountStepsCubit>(context);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(52.h),
        Padding(
          padding: EdgeInsetsDirectional.only(start: 16.w),
          child: Row(
            children: [
              CustomBackButton(
                onPressed: () {
                  if (createAccountStepsCubit.steps > 1) {
                    createAccountStepsCubit.decreaseStep();
                  } else {
                    Get.back();
                  }
                },
              ),
              Spacer(),
              BlocBuilder<CreateAccountStepsCubit, CreateAccountStepsState>(
                builder: (context, state) {
                  return CustomStepper(
                    activeSteps: state is StepChanged
                        ? state.activeStep
                        : createAccountStepsCubit.steps,
                    steps: 5,
                  );
                },
              ),
              Spacer(),
            ],
          ),
        ),
        Expanded(
          child: PageView(
            controller: createAccountStepsCubit.pageController,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              EnterNameStep().animate().fadeIn(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  ),
              EnterAgeStep().animate().fadeIn(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  ),
              EnterPasswordStep().animate().fadeIn(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  ),
              GenderSelectionStep().animate().fadeIn(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  ),
              AddPhotoStep().animate().fadeIn(
                    duration: Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  ),
            ],
          ),
        ),
      ],
    );
  }
}
