import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/child/presentation/view_model/add_child_cubit/add_child_step_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class EnterChildNameStep extends StatefulWidget {
  const EnterChildNameStep({super.key});

  @override
  State<EnterChildNameStep> createState() => _EnterChildNameStepState();
}

class _EnterChildNameStepState extends State<EnterChildNameStep> {
  late AddChildStepCubit addChildStepsCubit;

  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    addChildStepsCubit = BlocProvider.of<AddChildStepCubit>(context);
    doesUserEnterNames();
  }

  void doesUserEnterNames() {
    addChildStepsCubit.firstNameController.addListener(updateButtonState);
    addChildStepsCubit.lastNameController.addListener(updateButtonState);
  }

  void updateButtonState() {
    setState(() {
      isButtonEnabled =
          addChildStepsCubit.firstNameController.text.isNotEmpty &&
              addChildStepsCubit.lastNameController.text.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              CustomTextFormField(
                label: "first_name".tr,
                textEditingController: addChildStepsCubit.firstNameController,
              ),
              Gap(16.h),
              CustomTextFormField(
                label: "last_name".tr,
                textEditingController: addChildStepsCubit.lastNameController,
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
                addChildStepsCubit.increaseStep();
              }
            },
          ),
        )
      ],
    );
  }
}
