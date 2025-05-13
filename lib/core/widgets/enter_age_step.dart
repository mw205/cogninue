import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/step_title.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class EnterAgeStep extends StatefulWidget {
  const EnterAgeStep({
    super.key,
    this.onContinue,
    required this.onSelectDate,
    required this.controller,
    this.title,
  });
  final VoidCallback? onContinue;

  final TextEditingController controller;
  final String? title;

  final void Function(DateTime newDate) onSelectDate;
  @override
  EnterAgeStepState createState() => EnterAgeStepState();
}

class EnterAgeStepState extends State<EnterAgeStep> {
  DateTime? selectedDate;

  @override
  void initState() {
    super.initState();
  }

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
                      widget.onSelectDate(selectedDate!);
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
    return Column(
      children: [
        widget.title != null
            ? StepTitle(
                title: "whats_your_age".tr,
              )
            : SizedBox(),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: ListView(
              physics: NeverScrollableScrollPhysics(),
              children: [
                GestureDetector(
                  onTap: () => _showDatePicker(context),
                  child: AbsorbPointer(
                    child: CustomTextFormField(
                      textEditingController: widget.controller,
                      label: selectedDate == null
                          ? "date_of_birth".tr
                          : "${selectedDate!.month}/${selectedDate!.day}/${selectedDate!.year}",
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.all(16.w),
          child: CustomButton(
            enabeled: selectedDate != null,
            borderRadius: 21.r,
            title: "continue".tr,
            onTap: () {
              if (selectedDate != null) {
                widget.onContinue!();
              }
            },
          ),
        )
      ],
    );
  }
}
