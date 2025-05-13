import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/step_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class EnterNameStep extends StatefulWidget {
  const EnterNameStep({
    super.key,
    required this.firstNameController,
    required this.lastNameController,
    this.onContinue,
    this.title,
  });
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final VoidCallback? onContinue;

  final String? title;
  @override
  State<EnterNameStep> createState() => _EnterNameStepState();
}

class _EnterNameStepState extends State<EnterNameStep> {
  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    doesUserEnterNames();
    WidgetsBinding.instance.addPostFrameCallback((_) => _validateStep());
  }

  void doesUserEnterNames() {
    widget.firstNameController.addListener(updateButtonState);
    widget.lastNameController.addListener(updateButtonState);
  }

  void _validateStep() {
    final isValid = (widget.firstNameController.text.isNotEmpty &&
        widget.lastNameController.text.isNotEmpty);
    if (isButtonEnabled != isValid) {
      setState(() {
        isButtonEnabled = isValid;
      });
    }
  }

  void updateButtonState() {
    setState(() {
      isButtonEnabled = widget.firstNameController.text.isNotEmpty &&
          widget.lastNameController.text.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        widget.title == null
            ? const SizedBox()
            : StepTitle(title: widget.title!),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              CustomTextFormField(
                label: "first_name".tr,
                textEditingController: widget.firstNameController,
              ),
              Gap(8.h),
              CustomTextFormField(
                label: "last_name".tr,
                textEditingController: widget.lastNameController,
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
              if (isButtonEnabled && widget.onContinue != null) {
                widget.onContinue!();
              }
            },
          ),
        )
      ],
    );
  }
}
