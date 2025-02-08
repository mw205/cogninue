import 'package:cogninue/core/utils/constants/app_text_styles.dart';
import 'package:cogninue/core/widgets/custom_app_bar.dart';
import 'package:cogninue/core/widgets/custom_button.dart';
import 'package:cogninue/features/authentication/presentation/views/create_account_steps_view.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/icon_avatar.dart';
import 'package:cogninue/features/authentication/presentation/views/widgets/otp_form.dart';
import 'package:cogninue/gen/assets.gen.dart';
import 'package:cogninue/gen/colors.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

class ConfirmationCodeBody extends StatefulWidget {
  const ConfirmationCodeBody({super.key});

  @override
  ConfirmationCodeBodyState createState() => ConfirmationCodeBodyState();
}

class ConfirmationCodeBodyState extends State<ConfirmationCodeBody> {
  final int otpLength = 6;
  bool isOtpFilled = false;
  bool? activateResendCode;
  @override
  void initState() {
    super.initState();
    setTimerToActivateResendCode();
  }

  void setTimerToActivateResendCode() {
    setState(() {
      activateResendCode = false;
    });
    Future.delayed(Duration(seconds: 60), () {
      setState(() {
        activateResendCode = true;
      });
    });
  }

  void _checkOtpFields(List<TextEditingController> controllers) {
    setState(() {
      isOtpFilled =
          controllers.every((controller) => controller.text.isNotEmpty);
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomAppBar(),
        Gap(24.h),
        Expanded(
          child: ListView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            children: [
              Row(
                children: [
                  IconAvatar(
                    child: Assets.images.shieldShapeFill.svg(),
                  ),
                ],
              ),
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
                    controller.addListener(() => _checkOtpFields(controllers));
                  }
                },
              ),
              Gap(16.h),
              Center(
                child: TextButton(
                  style: ButtonStyle(
                    overlayColor: WidgetStatePropertyAll(Colors.transparent),
                  ),
                  onPressed: () {
                    if (activateResendCode == true) {
                      setTimerToActivateResendCode();
                    }
                  },
                  child: Text(
                    'Resend code!',
                    style: AppTextStyles.kNeutrual6016FontW500.copyWith(
                      color: activateResendCode!
                          ? ColorName.primary
                          : ColorName.neutral60,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.all(16.w),
          child: CustomButton(
            enabeled: isOtpFilled,
            borderRadius: 21.r,
            title: "Continue",
            onTap: () {
              Get.toNamed(CreateAccountStepsView.id);
            },
          ),
        ),
      ],
    );
  }
}
