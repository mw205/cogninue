import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_app_bar_with_langauge_button.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/authentication/presentation/views/scanner_view.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/header_with_description.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class RegisterAsChildViewBody extends StatelessWidget {
  const RegisterAsChildViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBarWithLanguageButton(),
        Gap(28.h),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              HeaderWithDescription(
                icon: Assets.images.userFollow.svg(),
                title: "Join as Child",
                description:
                    "Learn, play, and thrive with fun, guided support.",
              ),
              Gap(28.h),
              CustomTextFormField(label: "Child ID"),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.all(16.h),
          child: CustomButton(
            borderRadius: 21.r,
            // enabeled: ,
            onTap: () {}, title: "Login",
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            right: 16.h,
            left: 16.h,
            bottom: 16.h,
          ),
          child: CustomButton(
            borderRadius: 21.r,
            color: ColorName.surfaceContainerQuanternary,
            onTap: () {
              Get.toNamed(ScannerView.id);
            },
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 18.5.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Assets.images.qrScanner.svg(),
                  Gap(8.w),
                  Text(
                    "Scan QR code",
                    style: AppTextStyles.kBlack16FontW600,
                  ),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}
