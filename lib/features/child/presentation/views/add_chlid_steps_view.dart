import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_back_button.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/header_with_description.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class AddChlidStepsView extends StatefulWidget {
  const AddChlidStepsView({
    super.key,
  });

  @override
  State<AddChlidStepsView> createState() => _AddChlidStepsViewState();
}

class _AddChlidStepsViewState extends State<AddChlidStepsView> {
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
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.only(right: 16.w, left: 16.w),
        children: [
          Row(
            children: [
              CustomBackButton(),
              Spacer(),
              Text(
                'add_new_child'.tr,
                style: AppTextStyles.kBlack16FontW500,
              ),
              Spacer()
            ],
          ),
          Gap(39.5.h),
          HeaderWithDescription(
            icon: Assets.images.userFollow.svg(),
            title: "add_child".tr,
            description: "",
          ),
          Column(
            spacing: 20.h,
            children: [
              CustomTextFormField(label: "child_name".tr),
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
              CustomTextFormField(label: "user_name".tr),
              CustomTextFormField(
                label: "password".tr,
                obscureText: true,
              ),
              CustomTextFormField(
                label: "confirm_password".tr,
                obscureText: true,
              ),
            ],
          ),
          Gap(90.h),
          Padding(
            padding: const EdgeInsets.only(bottom: 37.0),
            child: CustomButton(
              borderRadius: 21.r,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                child:
                    Text("continue".tr, style: AppTextStyles.kWhite16FontW500),
              ),
              onTap: () {
                Get.back();
              },
            ),
          ),
        ],
      ),
    );
  }
}
