import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_app_bar.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/register/presentation/views/confirmation_code_view.dart';
import 'package:cogninue/features/register/presentation/views/widgets/custom_circle_avatar.dart';
import 'package:cogninue/features/register/presentation/views/widgets/terms_text.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class CreateAnAccountBody extends StatelessWidget {
  const CreateAnAccountBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          CustomAppBar(),
          Gap(24.h),
          CustomCircleAvatar(
            child: Assets.images.mailFill.svg(),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Gap(
                  16.h,
                ),
                Text(
                  'Create an account',
                  style: AppTextStyles.kBlack28FontW600,
                ),
                Text(
                  'We need it to verify your account and for that only: it will never appear on your profile.',
                  style: AppTextStyles.kTextTeretiary16FontW400,
                ),
                Gap(
                  24.h,
                ),
                CustomTextFormField(
                  label: 'Email',
                ),
                Gap(
                  8.h,
                ),
                Text(
                  'Hinge will send you a text with a verification code.',
                  style: AppTextStyles.kTextTeretiary12FontW400,
                ),
                Gap(
                  328.h,
                ),
                CustomButton(
                    boarderRadius: 21.r,
                    title: "Continue",
                    onTap: () {
                      Get.toNamed(ConfirmationCodeView.id);
                    }),
                Gap(
                  16.h,
                ),
                TermsText(),
                Gap(
                  16.h,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
