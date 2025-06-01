import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_app_bar.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../../../core/widgets/custom_textfield.dart';

class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});
  static String id = "/edit_profile";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  spacing: 8.h,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomAppBar(
                      title: "edit_profile".tr,
                    ),
                    Gap(10),
                    CustomTextFormField(
                      label: 'first_name'.tr,
                    ),
                    CustomTextFormField(
                      label: 'nickname'.tr,
                    ),
                    CustomTextFormField(
                      label: 'email'.tr,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    CustomTextFormField(
                      label: 'phone_number'.tr,
                      keyboardType: TextInputType.phone,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextFormField(
                            label: 'country'.tr,
                          ),
                        ),
                        Gap(4.w),
                        Expanded(
                          child: CustomTextFormField(
                            label: 'gender'.tr,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextFormField(
                            label: 'address'.tr,
                          ),
                        ),
                        Expanded(child: SizedBox()),
                      ],
                    ),
                    SizedBox(height: 24.h),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.h),
              child: CustomButton(
                onTap: () {},
                title: "submit".tr,
                borderRadius: 20.r,
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.h),
              child: TextButton(
                onPressed: () {},
                child: Text(
                  'remove'.tr,
                  style: AppTextStyles.kRed16FontW600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
