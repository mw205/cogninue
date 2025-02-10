import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_back_button.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/header_with_description.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class AddChildBottomSheet extends StatelessWidget {
  const AddChildBottomSheet({super.key});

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
                "Add new child's",
                style: AppTextStyles.kBlack16FontW500,
              ),
              Spacer()
            ],
          ),
          Gap(39.5.h),
          HeaderWithDescription(
            icon: Assets.images.userFollow.svg(),
            title: "Add Child",
            description: "",
          ),
          CustomTextFormField(label: "Child Name"),
          Gap(20.h),
          CustomTextFormField(
            label: "Birth Date",
            keyboardType: TextInputType.datetime,
          ),
          Gap(20.h),
          CustomTextFormField(label: "User Name"),
          Gap(20.h),
          CustomTextFormField(
            label: "password".tr,
            obscureText: true,
          ),
          Gap(20.h),
          CustomTextFormField(
            label: "Confirm Password",
            obscureText: true,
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
