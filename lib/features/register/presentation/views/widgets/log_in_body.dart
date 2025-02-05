import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_app_bar.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/core/widgets/custom_textfield.dart';
import 'package:cogninue/features/register/presentation/views/widgets/custom_circle_avatar.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';

class LogInBody extends StatelessWidget {
  const LogInBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          CustomAppBar(),
          Gap(24.h),
          CustomCircleAvatar(
            child: Assets.images.userFollow.svg(),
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
                  'Join as Parent',
                  style: AppTextStyles.kBlack28FontW600,
                ),
                Text(
                  'Monitor, connect, and support your child with ease.',
                  style: AppTextStyles.kTextTeretiary16FontW400,
                ),
                Gap(
                  24.h,
                ),
                CustomTextFormField(label: 'Email'),
                Gap(16.h),
                CustomTextFormField(label: 'Password'),
                Gap(16.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        'Forget password?',
                        style: AppTextStyles.kPrimary14FontW500
                            .copyWith(fontSize: 16.sp),
                      ),
                    )
                  ],
                ),
                Gap(304.h),
                CustomButton(
                    boarderRadius: 21.r, title: "Sign in", onTap: () {})
              ],
            ),
          ),
        ],
      ),
    );
  }
}
