import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_app_bar.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/features/register/presentation/views/step_1_view.dart';
import 'package:cogninue/features/register/presentation/views/widgets/custom_circle_avatar.dart';
import 'package:cogninue/features/register/presentation/views/widgets/otp_form.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class ConfirmationCodeBody extends StatefulWidget {
  const ConfirmationCodeBody({super.key});

  @override
  _ConfirmationCodeBodyState createState() => _ConfirmationCodeBodyState();
}

class _ConfirmationCodeBodyState extends State<ConfirmationCodeBody> {
  final int otpLength = 6;
  bool isOtpFilled = false;

  void _checkOtpFields(List<TextEditingController> controllers) {
    setState(() {
      isOtpFilled =
          controllers.every((controller) => controller.text.isNotEmpty);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          CustomAppBar(),
          Gap(24.h),
          CustomCircleAvatar(
            child: Assets.images.shieldShapeFill.svg(),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Gap(16.h),
                Text(
                  'Confirmation Code',
                  style: AppTextStyles.kBlack28FontW600,
                ),
                Text(
                  "We've sent a code to your email address. Please enter it below.",
                  style: AppTextStyles.kTextTeretiary16FontW400,
                ),
                Gap(24.h),
                OtpForm(
                  onGenerateFields: (controllers, focusNodes) {
                    for (var controller in controllers) {
                      controller
                          .addListener(() => _checkOtpFields(controllers));
                    }
                  },
                ),
                Gap(16.h),
                Center(
                  child: GestureDetector(
                    onTap: () {},
                    child: Text(
                      'Resend code!',
                      style: AppTextStyles.kNeutrual6016FontW500.copyWith(
                        color: isOtpFilled
                            ? ColorName.primary
                            : ColorName.neutral60,
                      ),
                    ),
                  ),
                ),
                Gap(365.h),
                CustomButton(
                  boarderRadius: 21.r,
                  title: "Continue",
                  onTap: () {
                    Get.toNamed(Step1View.id);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
