import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/authentication/presentation/view_models/create_account_steps_cubit/create_account_steps_cubit.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/step_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class EnterNameStep extends StatefulWidget {
  const EnterNameStep({super.key});

  @override
  State<EnterNameStep> createState() => _EnterNameStepState();
}

class _EnterNameStepState extends State<EnterNameStep> {
  late CreateAccountStepsCubit createAccountStepsCubit;

  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    createAccountStepsCubit = BlocProvider.of<CreateAccountStepsCubit>(context);
    doesUserEnterNames();
  }

  void doesUserEnterNames() {
    createAccountStepsCubit.firstNameController.addListener(updateButtonState);
    createAccountStepsCubit.lastNameController.addListener(updateButtonState);
  }

  void updateButtonState() {
    setState(() {
      isButtonEnabled =
          createAccountStepsCubit.firstNameController.text.isNotEmpty &&
              createAccountStepsCubit.lastNameController.text.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StepTitle(title: "whats_your_name".tr),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              CustomTextFormField(
                label: "first_name".tr,
                textEditingController:
                    createAccountStepsCubit.firstNameController,
              ),
              Gap(8.h),
              CustomTextFormField(
                label: "last_name".tr,
                textEditingController:
                    createAccountStepsCubit.lastNameController,
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.all(16.h),
          child: CustomButton(
            enabeled: isButtonEnabled,
            borderRadius: 21.r,
            title: "continue".tr,
            onTap: () {
              if (isButtonEnabled) {
                createAccountStepsCubit.increaseStep();

              }
            },
          ),
        )
      ],
    );
  }
}
