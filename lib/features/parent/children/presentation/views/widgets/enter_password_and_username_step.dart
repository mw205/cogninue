import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/authentication/data/models/password_min_requirement.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../../../core/widgets/custom_button.dart';

class EnterPasswordAndUsernameStep extends StatefulWidget {
  const EnterPasswordAndUsernameStep({
    super.key,
    this.userNameController,
    required this.passwordController,
    required this.onContinue,
  });
  final TextEditingController? userNameController;
  final TextEditingController passwordController;
  final VoidCallback onContinue;
  @override
  State<EnterPasswordAndUsernameStep> createState() =>
      _EnterPasswordAndUsernameStepState();
}

class _EnterPasswordAndUsernameStepState
    extends State<EnterPasswordAndUsernameStep> {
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
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            children: [
              widget.userNameController == null
                  ? SizedBox()
                  : CustomTextFormField(
                      label: "user_name".tr,
                      textEditingController: widget.userNameController,
                    ),
              Gap(16.h),
              CustomTextFormField(
                label: "create_password".tr,
                obscureText: true,
                textEditingController: widget.passwordController,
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
            onTap: widget.onContinue,
          ),
        ),
      ],
    );
  }
}
