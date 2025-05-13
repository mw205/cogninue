import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/authentication/data/models/password_min_requirement.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/password_requirement.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/step_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class EnterPasswordStep extends StatefulWidget {
  const EnterPasswordStep(
      {super.key,
      required this.passwordController,
      required this.onContinue,
      this.title});
  final TextEditingController passwordController;
  final VoidCallback onContinue;

  final String? title;
  @override
  State<EnterPasswordStep> createState() => _EnterPasswordStepState();
}

class _EnterPasswordStepState extends State<EnterPasswordStep> {
  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    widget.passwordController.addListener(_validatePassword);
  }

  _validatePassword() {
    String password = widget.passwordController.text;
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
        widget.title != null ? StepTitle(title: widget.title!) : SizedBox(),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            children: [
              CustomTextFormField(
                label: "create_password".tr,
                obscureText: true,
                textEditingController: widget.passwordController,
              ),
              Gap(8.h),
              Row(
                children: [
                  Text(
                    "minimum_requirement".tr,
                    style: AppTextStyles.kBlack16FontW500,
                  ),
                ],
              ),
              Gap(12.h),
              ...passwordRequirements.map(
                (req) => Padding(
                  padding: EdgeInsets.only(bottom: 5.h),
                  child: PasswordRequirement(
                      isSatisfied: req.satisfied, title: req.message.tr),
                ),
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
              if (isButtonEnabled) {
                widget.onContinue();
              }
            },
          ),
        ),
      ],
    );
  }
}
