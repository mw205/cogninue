import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/child/presentation/view_model/add_child_cubit/add_child_step_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class EnterChildAgeStep extends StatefulWidget {
  const EnterChildAgeStep({super.key});

  @override
  EnterChildAgeStepState createState() => EnterChildAgeStepState();
}

class EnterChildAgeStepState extends State<EnterChildAgeStep> {
  DateTime? selectedDate;
  late AddChildStepCubit createAccountStepsCubit;

  @override
  void initState() {
    super.initState();
    createAccountStepsCubit = BlocProvider.of<AddChildStepCubit>(context);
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
                createAccountStepsCubit.increaseStep();
              }
            },
          ),
        )
      ],
    );
  }
}
