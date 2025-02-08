import 'package:cogninue/core/utils/app_utils.dart';
import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/authentication/data/models/password_min_requirement.dart';
import 'package:cogninue/features/authentication/presentation/view_models/create_account_steps_cubit/create_account_steps_cubit.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/password_requirement.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/step_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class EnterPasswordStep extends StatefulWidget {
  const EnterPasswordStep({super.key});

  @override
  State<EnterPasswordStep> createState() => _EnterPasswordStepState();
}

class _EnterPasswordStepState extends State<EnterPasswordStep> {
  late CreateAccountStepsCubit createAccountStepsCubit;

  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    createAccountStepsCubit = BlocProvider.of<CreateAccountStepsCubit>(context);
    createAccountStepsCubit.passwordController.addListener(_validatePassword);
  }

  _validatePassword() {
    String password = createAccountStepsCubit.passwordController.text;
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
      message: 'Between 10 and 70 characters',
    ),
    PasswordMinRequirement(
      satisfied: false,
      message: 'An uppercase character',
    ),
    PasswordMinRequirement(
      satisfied: false,
      message: 'A lowercase character',
    ),
    PasswordMinRequirement(
      satisfied: false,
      message: 'A number',
    ),
    PasswordMinRequirement(
      satisfied: false,
      message: 'A special character',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StepTitle(title: "Set your Password"),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            children: [
              CustomTextFormField(
                label: "Create password",
                obscureText: true,
                textEditingController:
                    createAccountStepsCubit.passwordController,
              ),
              Gap(8.h),
              Row(
                children: [
                  Text(
                    'Minimum requirement',
                    style: AppTextStyles.kBlack16FontW500,
                  ),
                ],
              ),
              Gap(12.h),
              ...passwordRequirements.map(
                (req) => Padding(
                  padding: EdgeInsets.only(bottom: 5.h),
                  child: PasswordRequirement(
                      isSatisfied: req.satisfied, title: req.message),
                ),
              ),
              Gap(AppScreenUtils.h * 0.3),
              Padding(
                padding: EdgeInsets.all(16.w),
                child: CustomButton(
                  enabeled: isButtonEnabled,
                  borderRadius: 21.r,
                  title: "Continue",
                  onTap: () {},
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
