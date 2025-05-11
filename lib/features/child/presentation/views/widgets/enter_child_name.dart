import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class EnterChildNameStep extends StatefulWidget {
  const EnterChildNameStep(
      {super.key,
      required this.firstNameController,
      required this.lastNameController,
      this.onContinuePressed});
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final VoidCallback? onContinuePressed;
  @override
  State<EnterChildNameStep> createState() => _EnterChildNameStepState();
}

class _EnterChildNameStepState extends State<EnterChildNameStep> {
  bool isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    doesUserEnterNames();
  }

  void doesUserEnterNames() {
    widget.firstNameController.addListener(updateButtonState);
    widget.lastNameController.addListener(updateButtonState);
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
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              CustomTextFormField(
                label: "first_name".tr,
                textEditingController: widget.firstNameController,
              ),
              Gap(16.h),
              CustomTextFormField(
                label: "last_name".tr,
                textEditingController: widget.lastNameController,
              ),
            ],
          ),
        ),
        // Padding(
        //   padding: EdgeInsets.all(16.h),
        //   child: CustomButton(
        //     enabeled: isButtonEnabled,
        //     borderRadius: 21.r,
        //     title: "continue".tr,
        //     onTap: () {
        //       if (isButtonEnabled) {
        //         widget.increaseStep();
        //       }
        //     },
        //   ),
        // )
      ],
    );
  }
}
