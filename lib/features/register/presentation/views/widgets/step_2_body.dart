import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/register/presentation/views/step_3_view.dart';
import 'package:cogninue/features/register/presentation/views/widgets/shared_widget_in_steps.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';

class Step2Body extends StatefulWidget {
  const Step2Body({super.key});

  @override
  _Step2BodyState createState() => _Step2BodyState();
}

class _Step2BodyState extends State<Step2Body> {
  DateTime? selectedDate;

  void _showDatePicker(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext builder) {
        return AlertDialog(
          content: SizedBox(
            height: 166.h,
            width: 297.w,
            child: Column(
              children: [
                SizedBox(
                  height: 166.h,
                  child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.date,
                    initialDateTime: DateTime(2000, 1, 1),
                    onDateTimeChanged: (DateTime newDate) {
                      setState(() {
                        selectedDate = newDate;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          SharedWidgetInSteps(
            title: "What’s Your Age?",
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () => _showDatePicker(context),
                  child: AbsorbPointer(
                    child: CustomTextFormField(
                      label: selectedDate == null
                          ? "Date of Birth"
                          : "${selectedDate!.month}/${selectedDate!.day}/${selectedDate!.year}",
                    ),
                  ),
                ),
                Gap(446.h),
                CustomButton(
                  boarderRadius: 21.r,
                  title: "Continue",
                  onTap: () {
                    Get.toNamed(Step3View.id);
                  },
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
