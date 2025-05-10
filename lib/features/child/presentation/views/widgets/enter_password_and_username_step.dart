import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/authentication/data/models/password_min_requirement.dart';
import 'package:cogninue/features/child/presentation/view_model/add_child_cubit/add_child_step_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class EnterPasswordAndPasswordStep extends StatefulWidget {
  const EnterPasswordAndPasswordStep({super.key});

  @override
  State<EnterPasswordAndPasswordStep> createState() =>
      _EnterPasswordAndPasswordStepState();
}

class _EnterPasswordAndPasswordStepState
    extends State<EnterPasswordAndPasswordStep> {
  late AddChildStepCubit addChildStepsCubit;

  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    addChildStepsCubit = BlocProvider.of<AddChildStepCubit>(context);
    addChildStepsCubit.passwordController.addListener(_validatePassword);
  }

  _validatePassword() {
    String password = addChildStepsCubit.passwordController.text;
    setState(() {
      passwordRequirements[0].satisfied =
          password.length >= 10 && password.length <= 70;
      passwordRequirements[1].satisfied = password.contains(RegExp(r'[A-Z]'));
      passwordRequirements[2].satisfied = password.contains(RegExp(r'[a-z]'));
      passwordRequirements[3].satisfied = password.contains(RegExp(r'[0-9]'));
      passwordRequirements[4].satisfied =
          password.contains(RegExp(r'[!@#\$&*]'));
      isButtonEnabled = passwordRequirements.every((req) => req.satisfied);
    });
  }

  List<PasswordMinRequirement> passwordRequirements = [
    PasswordMinRequirement(
      satisfied: false,
      message: 'password_length',
    ),
    PasswordMinRequirement(
      satisfied: false,
      message: 'password_uppercase',
    ),
    PasswordMinRequirement(
      satisfied: false,
      message: 'password_lowercase',
    ),
    PasswordMinRequirement(
      satisfied: false,
      message: 'password_number',
    ),
    PasswordMinRequirement(
      satisfied: false,
      message: "password_special_character",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            children: [
              CustomTextFormField(
                label: "user_name".tr,
                textEditingController: addChildStepsCubit.userNameController,
              ),
              Gap(16.h),
              CustomTextFormField(
                label: "create_password".tr,
                obscureText: true,
                textEditingController: addChildStepsCubit.passwordController,
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.all(16.w),
          child: CustomButton(
            enabeled: isButtonEnabled,
            borderRadius: 21.r,
            title: "continue".tr,
            onTap: () {
              addChildStepsCubit.increaseStep();
            },
          ),
        ),
      ],
    );
  }
}
